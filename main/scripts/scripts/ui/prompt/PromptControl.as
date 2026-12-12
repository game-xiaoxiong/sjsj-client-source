package ui.prompt
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatControl;
   import errors.ApplyError;
   import errors.IError;
   import event.LocalEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import ui.prompt.center.AutoDestroyList;
   import utils.easing.Back;
   import utils.easing.TweenUtil;
   
   public class PromptControl implements IPromptControl
   {
      
      public static var show_debug_text:Boolean = true;
      
      private static var g_instance:PromptControl;
      
      private var m_autoList:AutoDestroyList;
      
      private var m_promptScene:PromptScene;
      
      private var m_errorDic:Dictionary;
      
      private var m_vecTexts:Vector.<TextField> = new Vector.<TextField>();
      
      public function PromptControl()
      {
         super();
         this.m_errorDic = new Dictionary();
         this.m_autoList = new AutoDestroyList();
      }
      
      public static function getInstance() : PromptControl
      {
         if(!g_instance)
         {
            g_instance = new PromptControl();
         }
         return g_instance;
      }
      
      public function changeShowStatus() : void
      {
         show_debug_text = !show_debug_text;
      }
      
      public function resetAutoTextInitX() : void
      {
         this.m_autoList.setAutoTextInitX();
      }
      
      public function autoDestroyText(param1:String) : void
      {
         if(param1 != "")
         {
            this.m_autoList.setAutoText(param1);
         }
      }
      
      public function autoDestroyTextMore(param1:String) : void
      {
         if(param1 != "")
         {
            this.m_autoList.setAutoTextMore(param1);
         }
      }
      
      public function checkExitAutoDestroyText(param1:String) : Boolean
      {
         if(param1 == "")
         {
            return false;
         }
         return this.m_autoList.checkExitAutoText(param1);
      }
      
      public function debugText(param1:Object, param2:int = 0) : void
      {
         if(!show_debug_text && param2 == 0)
         {
            return;
         }
         var _loc3_:String = param1.toString();
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer) && Boolean(LoadingConf.g_showDebugText))
         {
            if(param2 == 1)
            {
               this.autoDestroyText("<font color=\'#ff0000\'>内网调试:" + _loc3_ + "</font>");
            }
            else
            {
               this.autoDestroyText("<font color=\'#ffff00\'>内网调试:" + _loc3_ + "</font>");
            }
         }
      }
      
      public function showGamePrompt(param1:ErrorData, param2:String = "") : void
      {
         var _loc3_:* = null;
         if(!param1)
         {
            return;
         }
         var _loc4_:String = param1.errorText + param2;
         switch(int(param1.errorType))
         {
            case 0:
               this.autoDestroyText(_loc4_);
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("errorCfgEvent",param1.errorID));
               break;
            case 1:
               if(param1.errorID == 1300)
               {
                  _loc3_ = new PromptNetGameError(param1);
               }
               else
               {
                  _loc3_ = new PromptMsgBoxImp(param1);
               }
               _loc3_.content = _loc4_;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 2:
               try
               {
                  throw new ApplyError(param1.errorID,_loc4_);
               }
               catch(err:IError)
               {
                  err.throwError();
               }
         }
      }
      
      public function getErrorData(param1:int, param2:int, param3:String) : ErrorData
      {
         var _loc4_:ErrorData = new ErrorData();
         _loc4_.errorID = param1;
         _loc4_.errorType = param2;
         _loc4_.errorText = param3;
         return _loc4_;
      }
      
      public function showScenePormpt(param1:int = 1, param2:Array = null) : void
      {
         if(this.m_promptScene == null)
         {
            this.m_promptScene = new PromptScene();
         }
         this.m_promptScene.rest(param1,param2);
         TweenControl.getInstance().addTweenBefore(this.m_promptScene);
      }
      
      public function promptCenterScreenAndChat(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
         ChatControl.getInstance().promptInChatSystem(param1);
      }
      
      public function autoDestroyTextAtMousePosition(param1:String) : void
      {
         var _loc2_:TextField = getTextFile();
         _loc2_.text = param1;
         _loc2_.width = _loc2_.textWidth + 30;
         _loc2_.x = Global.g_Stage.mouseX - _loc2_.width / 2;
         if(Global.g_Stage.width < _loc2_.x + _loc2_.width)
         {
            _loc2_.x = Global.g_Stage.width - _loc2_.width;
         }
         _loc2_.y = Global.g_Stage.mouseY - 20;
         Global.g_SceneManager.addChildToScene(_loc2_,10);
         TweenUtil.tweenTo(_loc2_,2.5,{
            "y":_loc2_.y - 50,
            "onComplete":onTxtDisappear,
            "ease":Back.easeOut
         });
      }
      
      public function autoDestroyTextAtPosition(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:TextField = getTextFile();
         _loc4_.text = param1;
         _loc4_.width = _loc4_.textWidth + 30;
         _loc4_.x = param2 - _loc4_.width / 2;
         if(Global.g_Stage.width < _loc4_.x + _loc4_.width)
         {
            _loc4_.x = Global.g_Stage.width - _loc4_.width;
         }
         _loc4_.y = param3 - 20;
         Global.g_SceneManager.addChildToScene(_loc4_,10);
         TweenUtil.tweenTo(_loc4_,2.5,{
            "y":_loc4_.y - 50,
            "onComplete":onTxtDisappear,
            "ease":Back.easeOut
         });
      }
      
      private function onTxtDisappear(param1:*) : void
      {
         var _loc2_:TextField = param1 as TextField;
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         if(m_vecTexts.length < 5)
         {
            m_vecTexts.push(_loc2_);
         }
      }
      
      private function getTextFile() : TextField
      {
         if(m_vecTexts.length > 1)
         {
            return m_vecTexts.shift();
         }
         var _loc1_:TextFormat = new TextFormat("宋体",16,10092543,false);
         _loc1_.align = "center";
         var _loc2_:TextField = new TextField();
         _loc2_.defaultTextFormat = _loc1_;
         _loc2_.type = "dynamic";
         _loc2_.selectable = false;
         _loc2_.mouseEnabled = false;
         _loc2_.tabEnabled = false;
         _loc2_.wordWrap = false;
         _loc2_.height = 22;
         _loc2_.filters = [new GlowFilter(13434624,1,1,1,2),new GlowFilter(0,1,3,3,3)];
         return _loc2_;
      }
   }
}

