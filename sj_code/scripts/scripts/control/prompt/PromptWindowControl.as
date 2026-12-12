package control.prompt
{
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import ui.PopUpControl;
   import ui.prompt.BasicPrompt;
   import wx.core.UIComponent;
   import wx.events.CloseEvent;
   
   public final class PromptWindowControl extends EventDispatcher
   {
      
      private static var instance:PromptWindowControl;
      
      public static const PROMPT_TYPE_YES:uint = 1;
      
      public static const PROMPT_TYPE_YES_NO:uint = 2;
      
      public static const PROMPT_TYPE_OK:uint = 3;
      
      public static const PROMPT_TYPE_OK_CANCEL:uint = 4;
      
      private static const BASIC_NUMBER:uint = 100;
      
      private var isLocked:Boolean = false;
      
      private var m_BasicPrompt:BasicPrompt;
      
      private var m_pormptDic:Dictionary;
      
      private var m_prompts:Array;
      
      private var m_bubblePanel:PromptRightBubblePanel;
      
      public function PromptWindowControl(param1:IEventDispatcher = null)
      {
         super(param1);
         this.m_pormptDic = new Dictionary();
         this.m_prompts = new Array();
      }
      
      public static function getInstance() : PromptWindowControl
      {
         if(!instance)
         {
            instance = new PromptWindowControl();
         }
         return instance;
      }
      
      public function prompt(param1:IPromptMessage, param2:Boolean = true) : BasicPrompt
      {
         if(this.isLocked)
         {
            return null;
         }
         var _loc3_:String = getQualifiedClassName(param1);
         var _loc4_:int = int(this.m_pormptDic[_loc3_]);
         if(param1.isSingle && _loc4_ > 0)
         {
            return null;
         }
         var _loc5_:BasicPrompt = this.popUpBasicPrompt(param1);
         _loc5_.autoClose = param2;
         this.m_prompts.push(_loc5_);
         this.m_pormptDic[_loc3_] = _loc4_ + 1;
         return _loc5_;
      }
      
      public function bubbleWindow(param1:String, param2:Function) : void
      {
         if(!this.m_bubblePanel)
         {
            this.m_bubblePanel = new PromptRightBubblePanel();
         }
         this.m_bubblePanel.showPanel(10000,param1,param2);
      }
      
      public function getCountOfPromptMessage(param1:Class) : uint
      {
         var _loc2_:String = getQualifiedClassName(param1);
         return int(this.m_pormptDic[_loc2_]);
      }
      
      public function removePrompt(param1:IPromptMessage) : void
      {
         var _loc2_:String = getQualifiedClassName(param1);
         var _loc3_:int = int(this.m_pormptDic[_loc2_]);
         if(_loc3_ >= 1)
         {
            this.m_pormptDic[_loc2_] = _loc3_ - 1;
         }
      }
      
      public function removePromptWindow(param1:IPromptMessage) : void
      {
         var _loc4_:BasicPrompt = null;
         var _loc2_:String = getQualifiedClassName(param1);
         var _loc3_:int = int(this.m_pormptDic[_loc2_]);
         var _loc5_:int = int(this.m_prompts.length);
         var _loc6_:int = _loc5_ - 1;
         if(_loc3_ >= 1)
         {
            _loc4_ = this.m_prompts[_loc6_] as BasicPrompt;
            _loc4_.windowClose();
            this.m_prompts.splice(_loc6_,1);
         }
      }
      
      public function removePromptsByPromptMessage(param1:Class) : void
      {
         var _loc2_:BasicPrompt = null;
         var _loc3_:String = getQualifiedClassName(param1);
         var _loc4_:int = int(this.m_pormptDic[_loc3_]);
         if(_loc4_ < 1)
         {
            return;
         }
         var _loc5_:int = int(this.m_prompts.length);
         var _loc6_:int = _loc5_ - 1;
         while(_loc6_ >= 0)
         {
            _loc2_ = this.m_prompts[_loc6_] as BasicPrompt;
            if(_loc2_.promptMessage is param1)
            {
               _loc2_.windowClose();
               this.m_prompts.splice(_loc6_,1);
            }
            _loc6_--;
         }
      }
      
      public function lock() : void
      {
         this.isLocked = true;
      }
      
      public function unLock() : void
      {
         this.isLocked = false;
      }
      
      public function isLock() : Boolean
      {
         return this.isLocked;
      }
      
      private function popUpBasicPrompt(param1:IPromptMessage) : BasicPrompt
      {
         var _loc2_:BasicPrompt = null;
         var _loc3_:uint = 0;
         switch(param1.type)
         {
            case PROMPT_TYPE_YES:
               _loc3_ = Alert.YES;
               break;
            case PROMPT_TYPE_YES_NO:
               _loc3_ = uint(Alert.YES | Alert.NO);
               break;
            case PROMPT_TYPE_OK:
               _loc3_ = Alert.OK;
               break;
            case PROMPT_TYPE_OK_CANCEL:
               _loc3_ = uint(Alert.OK | Alert.CANCEL);
         }
         if(Boolean(_loc3_ & Alert.OK) || Boolean(_loc3_ & Alert.CANCEL) || Boolean(_loc3_ & Alert.YES) || Boolean(_loc3_ & Alert.NO))
         {
            _loc2_ = new BasicPrompt(_loc3_,param1);
            _loc2_.showCloseButton = true;
            _loc2_.layer = param1.layer;
         }
         _loc2_.title = param1.title;
         if(this.basicPromptCloseHandler != null)
         {
            _loc2_.addEventListener(CloseEvent.CLOSE,this.basicPromptCloseHandler);
         }
         if(_loc2_.x == 0 && _loc2_.y == 0)
         {
            PopUpControl.centerPopUp(_loc2_);
         }
         PopUpControl.addPopUp(_loc2_,null,param1.isModal);
         return _loc2_;
      }
      
      private function popUpPrompt(param1:IPromptMessage) : UIComponent
      {
         var _loc2_:UIComponent = null;
         switch(param1.type)
         {
            case PROMPT_TYPE_YES:
         }
         return _loc2_;
      }
      
      private function basicPromptCloseHandler(param1:CloseEvent) : void
      {
         var _loc2_:IPromptMessage = param1.currentTarget.promptMessage;
         switch(param1.detail)
         {
            case Alert.YES:
               _loc2_.onYes();
               break;
            case Alert.NO:
               _loc2_.onNo();
               break;
            case Alert.OK:
               _loc2_.onOk();
               break;
            case Alert.CANCEL:
               _loc2_.onCancel();
         }
         this.removePrompt(_loc2_);
      }
   }
}

