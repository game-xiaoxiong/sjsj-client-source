package func.fishGame.ui
{
   import control.KeyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import func.fishGame.FishGameControl;
   import func.fishGame.data.FishGameData;
   import net.protocol.fishGame.FishGameSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class FishGamePanel extends CommonWindow
   {
      
      private var m_mcFail:MovieClip;
      
      private var m_mcSuccess:MovieClip;
      
      private var m_txtPass:F_label;
      
      private var m_txtTickCount:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_funcData:FishGameData;
      
      private var m_yugouTween:RollingYugou;
      
      private var m_flyingYugou:Bitmap;
      
      private var m_justHit:Boolean;
      
      private var m_lastPass:int = 0;
      
      private var m_fishLayer:MovieClip;
      
      private var m_toolGridVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      public function FishGamePanel()
      {
         super();
      }
      
      protected function onFishGameKeyDown(param1:int) : void
      {
         if(m_funcData.gameStatus != 1)
         {
            return;
         }
         switch(param1 - 32)
         {
            case 0:
            case 8:
               startYugouFly();
               break;
            case 6:
               if(FishGameControl.getInstance().checkInBuff(2))
               {
                  startTakeRope();
               }
         }
      }
      
      private function startTakeRope() : void
      {
         m_yugouTween.takeRopeBack();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_yugouTween = new RollingYugou(m_mainView["fla_renderItemYugou"]);
         m_fishLayer = m_mainView["fla_mcFishLayer"];
         m_txtPass = new F_label(m_mainView["fla_txtPassCount"]);
         m_txtScore = new F_label(m_mainView["fla_txtScore"]);
         m_txtTickCount = new F_label(m_mainView["fla_txtTickCount"]);
         m_mcFail = m_mainView["fla_mcFail"];
         m_mcFail.stop();
         m_mcSuccess = m_mainView["fla_mcSuccess"];
         m_mcSuccess.stop();
         m_mcFail.mouseEnabled = false;
         m_mcFail.mouseChildren = false;
         m_mcSuccess.mouseEnabled = false;
         m_mcSuccess.mouseChildren = false;
         m_txtPass.bold = true;
         m_txtScore.bold = true;
         m_txtTickCount.bold = true;
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_toolGridVec.push(new F_absGrid(_loc1_,m_mainView["fla_gridTool" + _loc1_]));
            _loc1_++;
         }
         m_funcData = FishGameControl.getInstance().funcData;
      }
      
      public function setTickCount(param1:String) : void
      {
         m_txtTickCount.text = param1;
      }
      
      private function checkInRect(param1:Number, param2:Number, param3:MovieClip) : Boolean
      {
         if(param1 > param3.x && param1 < param3.x + param3.width)
         {
            if(param2 > param3.y && param2 < param3.y + param3.height)
            {
               return true;
            }
         }
         return false;
      }
      
      public function startYugouFly() : void
      {
         m_yugouTween.startToFish();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FishGame";
         mainViewClass = "FishGame_MainView_Mc";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         super.updateWhenMainDataChange();
         FishGameControl.getInstance().updateScoreText();
         if(m_funcData.currentPass != m_lastPass)
         {
            m_lastPass = m_funcData.currentPass;
            m_txtPass.text = FishGameControl.getInstance().getPassText();
         }
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            if(FishGameControl.getInstance().checkInBuff(_loc1_))
            {
               _loc2_ = GameData.g_propList.getProp(30082 + _loc1_);
               m_toolGridVec[_loc1_ - 1].addOrUpdateIcon(_loc2_);
            }
            else
            {
               m_toolGridVec[_loc1_ - 1].removeIcon();
            }
            _loc1_++;
         }
      }
      
      private function closePanel() : void
      {
         this.hide();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         super.updateWhenShow();
         FishGameSend.requestFishGameData();
         if(!FishGameControl.getInstance().checkTimeEnable() && FishGameControl.getInstance().funcData.gameStatus != 3)
         {
            _loc2_ = "看着成色姣好的炎魂结晶，程普咧牙大笑回营地休息。";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"大丰收",3,closePanel);
            _loc1_.yesLabel = "确认";
            _loc1_.tipContent = "今天次数已用完，请明天再来";
            _loc1_.closeCallBack = closePanel;
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         KeyControl.addKeyDownListener(onFishGameKeyDown);
         if(m_funcData.gameStatus == 3)
         {
            FishGameControl.getInstance().openGameDialog("start");
         }
         else
         {
            FishGameControl.getInstance().openGameDialog("start");
            m_yugouTween.startRoll();
         }
      }
      
      public function getFishLayer() : MovieClip
      {
         return m_fishLayer;
      }
      
      public function addFlyingYugou(param1:Bitmap) : void
      {
         m_mainView.addChild(param1);
      }
      
      public function updateScoreText(param1:String) : void
      {
         m_txtScore.text = param1;
      }
      
      public function showSuccess() : void
      {
         m_mcSuccess.gotoAndPlay(1);
      }
      
      public function showFail() : void
      {
         m_mcFail.gotoAndPlay(1);
      }
      
      override public function windowClose() : void
      {
         var _loc2_:String = "是否退出游戏";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4,insistToClose);
         _loc1_.yesLabel = "现在退出";
         _loc1_.noLabel = "再玩一会";
         _loc1_.tipContent = "下次刷新之前可以继续本关游戏";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function insistToClose() : void
      {
         FishGameControl.getInstance().pauseGame();
         super.windowClose();
      }
   }
}

