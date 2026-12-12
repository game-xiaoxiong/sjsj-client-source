package ui.room.prepareFight
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import control.KeyControl;
   import control.TweenControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.pass.PassControl;
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.map.Send;
   import ui.prompt.PromptControl;
   import ui.soul.soulForce.ElementIcon;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DisplayTool;
   
   public class PrepareFightEvaluatePanel extends F_window implements ITween
   {
      
      private var SHOW_TYPE_FLOOR:Array = [3,5,6];
      
      private const SHOW_FAILED:Array = [1,2];
      
      private const SHOW_SUCCESS:Array = [1,3,4,5,6];
      
      private const LABEL_NAME:Array = ["","Level","Floor","MonsterDamage","BossDamage","MaxCombo","MinHurt"];
      
      private const SHOW_SPEED:Array = [0,0.1,0.1,100,100,0.1,0.1];
      
      private const MAX_TIME:int = 3000;
      
      private const WAITING_TIME:int = 3000;
      
      private var m_txtSoulName:F_label;
      
      private var m_avatar:ResetBitmap;
      
      private var m_ElementIcon:ElementIcon;
      
      private var m_QualityIcon:ResetBitmap;
      
      private var m_mcFailed:MovieClip;
      
      private var m_mcSuccess:MovieClip;
      
      private var m_mcEffect:MovieClip;
      
      private var m_failedArr:Array;
      
      private var m_successArr:Array;
      
      private var m_evaluateInfo:Array;
      
      private var m_showType:int;
      
      private var m_showStep:int;
      
      private var m_showTime:int;
      
      public function PrepareFightEvaluatePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PassData = PassControl.getInstance().cachePassData;
         if(_loc2_)
         {
            _loc1_ = int(_loc2_.PassNum);
            SHOW_TYPE_FLOOR = [int((_loc1_ + 1) / 2),_loc1_ - 1,_loc1_];
         }
         super.initialize();
         hasMask = true;
         m_barType = 2;
         layer = 8;
         m_resourceList = ["PrepareFightEvaluateRes"];
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_PrepareFight_Evaluate_Mc") as MovieClip;
         var _loc1_:MovieClip = m_mainView["fla_mcSoulAvatar"] as MovieClip;
         m_txtSoulName = new F_label(_loc1_["fla_txtName"] as TextField);
         m_avatar = new ResetBitmap();
         (_loc1_["fla_mcSoulHolder"] as MovieClip).addChild(m_avatar);
         m_ElementIcon = new ElementIcon();
         (_loc1_["fla_mcElementIconHolder"] as MovieClip).addChild(m_ElementIcon);
         m_QualityIcon = new ResetBitmap();
         (_loc1_["fla_mcQualityIconHolder"] as MovieClip).addChild(m_QualityIcon);
         m_mcFailed = m_mainView["fla_mcFailed"] as MovieClip;
         m_mcSuccess = m_mainView["fla_mcSuccess"] as MovieClip;
         m_failedArr = [];
         m_successArr = [];
         _loc2_ = 0;
         while(_loc2_ < SHOW_FAILED.length)
         {
            m_failedArr[_loc2_ + 1] = new PrepareFightEvaluateItem(m_mcFailed["fla_mc" + LABEL_NAME[SHOW_FAILED[_loc2_]]] as MovieClip,SHOW_FAILED[_loc2_],SHOW_SPEED[SHOW_FAILED[_loc2_]],3000);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < SHOW_SUCCESS.length)
         {
            m_successArr[_loc2_ + 1] = new PrepareFightEvaluateItem(m_mcSuccess["fla_mc" + LABEL_NAME[SHOW_SUCCESS[_loc2_]]] as MovieClip,SHOW_SUCCESS[_loc2_],SHOW_SPEED[SHOW_SUCCESS[_loc2_]],3000);
            _loc2_++;
         }
         super.createChildren();
         this.x = 98;
         this.play();
      }
      
      private function play() : void
      {
         var _loc5_:Array = null;
         var _loc3_:PrepareFightEvaluateItem = null;
         m_evaluateInfo = PrepareFightControl.getInstance().passInfo;
         var _loc1_:Array = PrepareFightControl.getInstance().lastInfo;
         var _loc2_:int = int(m_evaluateInfo[2]);
         if(_loc2_ <= SHOW_TYPE_FLOOR[0])
         {
            m_showType = 1;
            m_mcFailed.visible = true;
            m_mcSuccess.visible = false;
         }
         else if(_loc2_ <= SHOW_TYPE_FLOOR[1])
         {
            m_showType = 2;
            m_mcFailed.visible = true;
            m_mcSuccess.visible = false;
         }
         else
         {
            if(_loc2_ > SHOW_TYPE_FLOOR[2])
            {
               PromptControl.getInstance().debugText("没有评价数据啊，这不科学！");
               this.hide();
               return;
            }
            m_showType = 3;
            m_mcFailed.visible = false;
            m_mcSuccess.visible = true;
         }
         if(m_showType == 3)
         {
            _loc5_ = m_successArr;
         }
         else
         {
            _loc5_ = m_failedArr;
         }
         for each(_loc3_ in _loc5_)
         {
            _loc3_.reset(_loc1_[_loc3_.index],m_evaluateInfo[_loc3_.index]);
         }
         var _loc4_:PropBaseData = SoulModel.getInstance().getSoul(GameData.me.slotID).ball;
         if(_loc4_)
         {
            m_QualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(_loc4_));
            m_ElementIcon.update(_loc4_);
            m_avatar.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBodyName(_loc4_.itemId));
            m_txtSoulName.text = _loc4_.name;
         }
         m_showTime = 0;
         m_showStep = 0;
         TweenControl.getInstance().addTween(this);
         KeyControl.addKeyUpListener(onkeyDown);
         m_mainView.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         onkeyDown(74);
      }
      
      private function onkeyDown(param1:int) : void
      {
         if(param1 == 74)
         {
            if(m_showStep == 0)
            {
               m_showStep = m_showStep + 1;
            }
            else if(m_showStep < 0)
            {
               hide();
            }
            else
            {
               refresh(3000);
            }
         }
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         play();
      }
      
      override public function hide() : void
      {
         super.hide();
         TweenControl.getInstance().removeTween(this);
         KeyControl.removeKeyUpListener(onkeyDown);
         m_mainView.removeEventListener("click",onClick);
         m_mainView.removeChild(m_mcEffect);
         DisplayTool.stopMovieClip(m_mcEffect);
         m_mcEffect = null;
         Send.leaveInstance();
      }
      
      private function showLogo() : void
      {
         m_mcEffect = Global.g_ResourcesManager.getResForDisObj("Fla_Evaluate_Level" + m_showType + "_Mc") as MovieClip;
         m_mcEffect.x = 600;
         m_mcEffect.y = 90;
         m_mainView.addChild(m_mcEffect);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:PrepareFightEvaluateItem = null;
         if(m_showStep == 0)
         {
            m_showStep = m_showStep + 1;
         }
         else if(m_showStep < 0)
         {
            m_showTime += param1;
            if(m_showTime > 3000)
            {
               this.hide();
            }
         }
         else
         {
            if(m_showType == 3)
            {
               _loc2_ = m_successArr[m_showStep];
            }
            else
            {
               _loc2_ = m_failedArr[m_showStep];
            }
            if(_loc2_)
            {
               _loc2_.refresh(param1);
               if(_loc2_.complete)
               {
                  m_showStep = m_showStep + 1;
               }
            }
            else
            {
               showLogo();
               m_showStep = -1;
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

