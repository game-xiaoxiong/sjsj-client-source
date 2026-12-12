package ui.sceneMovie
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.ResetBitmap;
   import control.pass.PassControl;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import ui.sceneMovie.base.IPassMovie;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class AdventureMovie extends UIComponent implements IPassMovie
   {
      
      private static var m_instance:AdventureMovie;
      
      private var m_mainView:MovieClip;
      
      private var m_bar:F_progressBar;
      
      private var m_text:F_label;
      
      private var m_image:ResetBitmap;
      
      private var m_bossImage:ResetBitmap;
      
      private var m_container:MovieClip;
      
      private var m_type:int;
      
      private var m_isStartClear:Boolean;
      
      private var m_mcFailureTip:MovieClip;
      
      private var m_tipImage:ResetBitmap;
      
      public function AdventureMovie()
      {
         super();
         layer = 10;
      }
      
      public static function getInstance() : AdventureMovie
      {
         if(!m_instance)
         {
            m_instance = new AdventureMovie();
         }
         return m_instance;
      }
      
      public static function play(param1:int = 0, param2:int = 2000, param3:int = 500) : void
      {
         PassAnimationContorl.getInstance().play(getInstance(),param1,param2,param3);
         getInstance().show();
      }
      
      public static function setType(param1:int) : void
      {
         getInstance().type = param1;
      }
      
      public static function resetTypeAndPlay(param1:int = 0) : void
      {
         var _loc3_:int = 1;
         var _loc2_:int = 0;
         if(PassControl.getInstance().isSuccess == true)
         {
            _loc3_ = 1;
         }
         else
         {
            _loc3_ = -1;
         }
         if(param1 != 0)
         {
            _loc3_ = param1;
         }
         switch(int(staticCFG.previousFightArea) - 3)
         {
            case 0:
               _loc2_ = 2;
               break;
            case 4:
               _loc2_ = 1;
               break;
            default:
               _loc2_ = 2;
         }
         _loc2_ *= _loc3_;
         if(_loc2_ != 0)
         {
            getInstance().type = _loc2_;
            play();
         }
      }
      
      override public function show() : void
      {
         super.show();
         staticCFG.otherStopKey = true;
      }
      
      override public function hide() : void
      {
         super.hide();
         staticCFG.otherStopKey = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_isStartClear = false;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_AdentureLoading_Bar") as MovieClip;
         m_bar = new F_progressBar(m_mainView["fla_mcProgress1"]);
         m_text = new F_label(m_mainView["fla_mcProgress1"]["fla_textPercent"]);
         m_mcFailureTip = m_mainView["fla_mcFailureTip"] as MovieClip;
         m_tipImage = new ResetBitmap();
         m_mcFailureTip.addChild(m_tipImage);
         m_image = new ResetBitmap();
         m_bossImage = new ResetBitmap("SJ_AdentureLoading_SPBoss");
         m_bossImage.visible = false;
         m_container = m_mainView["fla_mcImage"];
         m_container.addChild(m_image);
         m_mainView.addChild(m_bossImage);
         addChild(m_mainView);
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
         switch(m_type.toString())
         {
            case "1":
               m_bossImage.visible = false;
               m_tipImage.visible = false;
               m_bar.visible = true;
               m_image.getBitmapDataByStr("SJ_AdentureLoading_Success");
               break;
            case "-1":
               m_bossImage.visible = false;
               m_bar.visible = true;
               m_image.getBitmapDataByStr("SJ_AdentureLoading_Failure");
               m_tipImage.visible = true;
               this.checkFailureImage();
               break;
            case "-2":
               m_image.getBitmapDataByStr("SJ_HunterLoading_Failure");
               m_bossImage.visible = false;
               m_bar.visible = true;
               m_tipImage.visible = true;
               this.checkFailureImage();
               break;
            case "2":
               m_image.getBitmapDataByStr("SJ_HunterLoading_Success");
               m_bossImage.visible = false;
               m_tipImage.visible = false;
               m_bar.visible = true;
               break;
            case "0":
               m_bossImage.getBitmapDataByStr("SJ_AdentureLoading_SPBoss");
               m_tipImage.visible = false;
               m_bossImage.visible = true;
               m_bar.visible = false;
         }
      }
      
      private function checkFailureImage() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:SkillData = null;
         if(GameData.me.level <= 30 || GameData.me.level <= 60 && m_type == -2)
         {
            this.m_tipImage.getBitmapDataByStr("SJ_AdentureLoading_Failure_LevelUp");
            return;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(_loc4_)
         {
            _loc3_ = 8;
            while(_loc3_ < 15)
            {
               _loc1_ = int(_loc4_.ball.soulBallPassiveSkill[_loc3_ - 8]);
               _loc2_ = GameData.g_skillAll.getSkill(_loc1_);
               if(_loc2_ && _loc2_.level < 5)
               {
                  this.m_tipImage.getBitmapDataByStr("SJ_AdentureLoading_Failure_Skill");
                  return;
               }
               _loc3_++;
            }
         }
         if(GameData.me.level <= 90)
         {
            this.m_tipImage.getBitmapDataByStr("SJ_AdentureLoading_Failure_LevelUp");
            return;
         }
         this.m_tipImage.getBitmapDataByStr("SJ_AdentureLoading_Failure_Orbment");
      }
      
      public function appear(param1:Number) : Boolean
      {
         alpha = 1;
         return false;
      }
      
      public function pause(param1:Number) : Boolean
      {
         alpha = 1;
         m_bar.nowValue = param1 * 100;
         m_text.text = m_bar.nowValue + "%";
         return m_isStartClear;
      }
      
      public function startClear() : void
      {
         m_isStartClear = true;
      }
      
      public function clear(param1:Number) : Boolean
      {
         m_bar.nowValue = 100;
         m_text.text = "100%";
         alpha = 1 - param1;
         if(param1 == 1)
         {
            onCompleted();
         }
         return false;
      }
      
      private function onCompleted() : void
      {
         hide();
         m_isStartClear = false;
      }
   }
}

