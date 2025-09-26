<?php

class UsersForm extends TPage
{
    protected $form;
    private $formFields = [];
    private static $database = 'chamado';
    private static $activeRecord = 'SystemUsers';
    private static $primaryKey = 'id';
    private static $formName = 'form_UsersForm';

    /**
     * Form constructor
     * @param $param Request
     */
    public function __construct( $param )
    {
        parent::__construct();

        if(!empty($param['target_container']))
        {
            $this->adianti_target_container = $param['target_container'];
        }

        // creates the form
        $this->form = new BootstrapFormBuilder(self::$formName);
        // define the form title
        $this->form->setFormTitle("Usuário");

        $criteria_frontpage_id = new TCriteria();
        $criteria_grupos = new TCriteria();

        $id = new TEntry('id');
        $name = new TEntry('name');
        $login = new TEntry('login');
        $password = new TPassword('password');
        $email = new TEntry('email');
        $frontpage_id = new TDBCombo('frontpage_id', 'chamado', 'SystemProgram', 'id', '{name}','name asc' , $criteria_frontpage_id );
        $grupos = new TDBCheckGroup('grupos', 'chamado', 'SystemGroup', 'id', '{name}','name asc' , $criteria_grupos );

        $name->addValidation("Name", new TRequiredValidator()); 
        $login->addValidation("Login", new TRequiredValidator()); 

        $id->setEditable(false);
        $frontpage_id->enableSearch();
        $grupos->setLayout('horizontal');
        $id->setSize(100);
        $name->setSize('100%');
        $login->setSize('100%');
        $email->setSize('100%');
        $grupos->setSize('100%');
        $password->setSize('100%');
        $frontpage_id->setSize('100%');

        $row1 = $this->form->addFields([new TLabel("Id:", null, '14px', null, '100%'),$id]);
        $row1->layout = ['col-sm-6'];

        $row2 = $this->form->addFields([new TLabel("Name:", '#ff0000', '14px', null, '100%'),$name],[new TLabel("Login:", '#ff0000', '14px', null, '100%'),$login],[new TLabel("Password:", '#ff0000', '14px', null, '100%'),$password]);
        $row2->layout = [' col-sm-4',' col-sm-4',' col-sm-4'];

        $row3 = $this->form->addFields([new TLabel("Email:", null, '14px', null, '100%'),$email],[new TLabel("Página inicial", null, '14px', null),$frontpage_id]);
        $row3->layout = [' col-sm-4',' col-sm-8'];

        $row4 = $this->form->addFields([new TLabel("Grupos:", null, '14px', null, '100%'),$grupos]);
        $row4->layout = [' col-sm-12'];

        // create the form actions
        $btn_onsave = $this->form->addAction("Salvar", new TAction([$this, 'onSave']), 'fas:save #ffffff');
        $this->btn_onsave = $btn_onsave;
        $btn_onsave->addStyleClass('btn-primary'); 

        parent::setTargetContainer('adianti_right_panel');

        $btnClose = new TButton('closeCurtain');
        $btnClose->class = 'btn btn-sm btn-default';
        $btnClose->style = 'margin-right:10px;';
        $btnClose->onClick = "Template.closeRightPanel();";
        $btnClose->setLabel("Fechar");
        $btnClose->setImage('fas:times');

        $this->form->addHeaderWidget($btnClose);

        parent::add($this->form);

        $style = new TStyle('right-panel > .container-part[page-name=UsersForm]');
        $style->width = '50% !important';   
        $style->show(true);

    }

    public function onSave($param = null) 
    {
        try
        {
            TTransaction::open(self::$database); // open a transaction

            $messageAction = null;

            $this->form->validate(); // validate form data

            $object = new SystemUsers(); // create an empty object 

            $data = $this->form->getData(); // get form data as array
            $object->fromArray( (array) $data); // load the object with data

            if( empty($object->id) )
            {
                if (SystemUsers::newFromLogin($object->login) instanceof SystemUsers)
                {
                    throw new Exception(_t('An user with this login is already registered'));
                }

                if (SystemUsers::newFromEmail($object->email) instanceof SystemUsers)
                {
                    throw new Exception(_t('An user with this e-mail is already registered'));
                }

                if ( empty($object->password) )
                {
                    throw new Exception(TAdiantiCoreTranslator::translate('The field ^1 is required', _t('Password')));
                }

                $object->active = 'Y';
            }

            if( $object->password )
            {
                $object->password = md5($object->password);
            }
            else
            {
                unset($object->password);
            }

            $object->store(); // save the object 

            $repository = SystemUserGroup::where('system_user_id', '=', $object->id);
            $repository->delete(); 

            if ($data->grupos) 
            {
                foreach ($data->grupos as $grupos_value) 
                {
                    $system_user_group = new SystemUserGroup;

                    $system_user_group->system_group_id = $grupos_value;
                    $system_user_group->system_user_id = $object->id;
                    $system_user_group->store();
                }
            }

            $messageAction = new TAction(['UsersHeaderList', 'onShow']);   

            if(!empty($param['target_container']))
            {
                $messageAction->setParameter('target_container', $param['target_container']);
            }

            $programs = SystemProgram::where('controller', 'in', ['SystemNotificationList', 'SystemNotificationFormView'])->load();

            if($programs)
            {
                foreach($programs as $program)
                {
                    $userProgram = SystemUserProgram::where('system_user_id', '=', $object->id)
                                                    ->where('system_program_id', '=', $program->id )
                                                    ->first();

                    if(!$userProgram)
                    {
                        $systemUserProgram = new SystemUserProgram();
                        $systemUserProgram->system_user_id = $object->id;
                        $systemUserProgram->system_program_id = $program->id;

                        $systemUserProgram->store();
                    }        
                }
            }

            // get the generated {PRIMARY_KEY}
            $data->id = $object->id; 

            $this->form->setData($data); // fill form data
            TTransaction::close(); // close the transaction

            new TMessage('info', "Registro salvo", $messageAction); 

                        TScript::create("Template.closeRightPanel();"); 

        }
        catch (Exception $e) // in case of exception
        {

            new TMessage('error', $e->getMessage()); // shows the exception error message
            $this->form->setData( $this->form->getData() ); // keep form data
            TTransaction::rollback(); // undo all pending operations
        }
    }

    public function onEdit( $param )
    {
        try
        {
            if (isset($param['key']))
            {
                $key = $param['key'];  // get the parameter $key
                TTransaction::open(self::$database); // open a transaction

                $object = new SystemUsers($key); // instantiates the Active Record 
                unset($object->password);

                $object->grupos = SystemUserGroup::where('system_user_id', '=', $object->id)->getIndexedArray('system_group_id', 'system_group_id');

                $this->form->setData($object); // fill the form 

                TTransaction::close(); // close the transaction 
            }
            else
            {
                $this->form->clear();
            }
        }
        catch (Exception $e) // in case of exception
        {
            new TMessage('error', $e->getMessage()); // shows the exception error message
            TTransaction::rollback(); // undo all pending operations
        }
    }

    /**
     * Clear form data
     * @param $param Request
     */
    public function onClear( $param )
    {
        $this->form->clear(true);

    }

    public function onShow($param = null)
    {

    } 

    public static function getFormName()
    {
        return self::$formName;
    }

}

