package func.kingdom.kingdomAttack
{
   import control.DelayManage;
   import control.TimeManage;
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.delayMsg.DelayMsgControl;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.mission.MissionModule;
   import ui.commonComponent.CommonPlayerRoomItem;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.uiLoad.ModuleLoadControl;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DisplayObjectUtils;
   
   public class KingdomAttackPanel extends CommonWindow
   {
      
      private static const COUNT_PER_ROUND:int = 60;
      
      private var m_playerRoomItem:CommonPlayerRoomItem;
      
      private var m_btnTiaozhan:SimpleButton;
      
      private var m_btnJixuxunzhao:SimpleButton;
      
      private var m_btnZhengzhan:SimpleButton;
      
      private var m_btnHuicheng:SimpleButton;
      
      private var m_enemy:KingdomAttackEnemy;
      
      private var m_txtCountDown:TextField;
      
      private var m_searchAnimation:MovieClip;
      
      private var m_btnBack:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_itemTip:F_itemTip;
      
      private var m_curCount:int = 0;
      
      private var m_isInLife:Boolean = false;
      
      public function KingdomAttackPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_playerRoomItem = new CommonPlayerRoomItem(m_mainView["fla_mcPlayer"],this,0);
         m_playerRoomItem.playerData = GameData.me;
         m_btnTiaozhan = m_mainView["fla_btnChanllege"];
         m_btnHuicheng = m_mainView["fla_btnClose"];
         m_btnJixuxunzhao = m_mainView["fla_btnContinue"];
         m_btnZhengzhan = m_mainView["fla_btnStart"];
         m_enemy = new KingdomAttackEnemy(m_mainView["fla_mcEnemy"],this,0);
         m_btnTiaozhan.addEventListener("click",onTiaozhanClick);
         m_btnHuicheng.addEventListener("click",onHuichengClick);
         m_btnZhengzhan.addEventListener("click",onZhengzhanClick);
         m_btnJixuxunzhao.addEventListener("click",onJixuxunzhaoClick);
         m_btnBack = m_mainView["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         m_txtCountDown = m_mainView["fla_txtCountDown"];
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_itemTip = new F_itemTip(m_btnJixuxunzhao);
         m_mcProgress.visible = false;
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         cancelSearch(true);
      }
      
      protected function onJixuxunzhaoClick(param1:MouseEvent) : void
      {
         switch(KingdomAttackControl.getInstance().checkCanAttack())
         {
            case 0:
               startSearch();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("征战所需肉块不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("城墙耐久度小于40%");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("未加入国家");
         }
      }
      
      private function onZhengzhanClick(param1:MouseEvent) : void
      {
      }
      
      private function onHuichengClick(param1:MouseEvent) : void
      {
         cancelSearch();
      }
      
      private function visibleBtn(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc4_:WallBuildingData = null;
         var _loc3_:int = 0;
         switch(param1)
         {
            case "Search":
               m_btnJixuxunzhao.visible = false;
               m_btnTiaozhan.visible = false;
               m_btnZhengzhan.visible = false;
               m_btnBack.visible = false;
               m_btnHuicheng.visible = true;
               break;
            case "Chanllege":
               m_btnJixuxunzhao.visible = false;
               m_btnTiaozhan.visible = false;
               m_btnZhengzhan.visible = false;
               m_btnBack.visible = false;
               break;
            case "Searched":
               m_btnJixuxunzhao.visible = true;
               m_btnTiaozhan.visible = true;
               m_btnBack.visible = true;
               _loc5_ = KingdomAttackControl.getInstance().getAttackFood();
               _loc2_ = "";
               _loc4_ = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
               if(_loc4_.duration <= 40)
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>城墙耐久度小于40</font></p>";
               }
               else
               {
                  _loc2_ += "";
               }
               _loc3_ = KingdomDataControl.getInstance().getRealResNumByType(34);
               if(_loc3_ < _loc5_)
               {
                  _loc2_ += "<p><font color=\'#ff0000\'>消耗肉块:" + _loc5_ + "</font>/" + _loc3_ + "</p>";
               }
               else
               {
                  _loc2_ += "<p><font color=\'#ffffff\'>消耗肉块:" + _loc5_ + "</font>/" + _loc3_ + "</p>";
               }
               m_itemTip.tipContent = _loc2_;
         }
      }
      
      private function startChanllege() : void
      {
         ModuleLoadControl.getInstance().setOutProgress(m_mcProgress,this);
         RoomControl.getInstance().requestAccessToOnePass(117501);
         visibleBtn("Chanllege");
      }
      
      private function onTiaozhanClick(param1:MouseEvent) : void
      {
         DelayMsgControl.getInstance().pushOutSceneCallback(show,true);
         playeAnimation("VS");
         startChanllege();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomAttack";
         mainViewClass = "KingdomAttack_MainView";
         closeByEsc = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      private function playeAnimation(param1:String) : void
      {
         var _loc2_:MovieClip = KingdomAttackControl.getInstance().getAnimation(param1);
         m_mainView.addChild(_loc2_);
         _loc2_.gotoAndPlay(1);
      }
      
      private function stopAnimation(param1:String) : void
      {
         var _loc2_:MovieClip = KingdomAttackControl.getInstance().getAnimation(param1);
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         _loc2_.gotoAndStop(1);
      }
      
      private function playSearchAnimation() : void
      {
         var _loc1_:MovieClip = KingdomAttackControl.getInstance().getAnimation("Search");
         m_mainView.addChild(_loc1_);
         _loc1_.gotoAndPlay(1);
      }
      
      private function stopSearchAnimation() : void
      {
         var _loc1_:MovieClip = KingdomAttackControl.getInstance().getAnimation("Search");
         if(_loc1_.parent)
         {
            _loc1_.parent.removeChild(_loc1_);
         }
         _loc1_.gotoAndStop(1);
      }
      
      private function startSearch() : void
      {
         stopSearch();
         playSearchAnimation();
         TimeManage.getInstance().add(1000,updateCountDown);
         visibleBtn("Search");
         DisplayObjectUtils.playMcInvert(m_enemy.content as MovieClip);
         m_enemy.content.addEventListener("enterFrame",onEnterFrame);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:int = 0;
         if((param1.currentTarget as MovieClip).currentFrame == 1)
         {
            _loc2_ = CommonUtils.getRandomInRange(1,3);
            DelayManage.getInstance().doDelay(_loc2_ * 1000,KingdomAttackControl.getInstance()._PT_StartSearch);
            m_enemy.content.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         stopAnimation("Search");
         stopAnimation("VS");
         m_mcProgress.visible = false;
         if(m_isInLife == false)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
            startSearch();
            if(m_playerRoomItem)
            {
               m_playerRoomItem.playerData = GameData.me;
            }
            m_isInLife = true;
         }
         else
         {
            m_btnJixuxunzhao.visible = true;
            m_btnTiaozhan.visible = false;
            m_btnBack.visible = true;
            m_btnHuicheng.visible = false;
            m_txtCountDown.text = "";
            (m_enemy.content as MovieClip).gotoAndStop(1);
         }
      }
      
      private function updateCountDown() : void
      {
         m_txtCountDown.text = (60 - m_curCount % 60).toString();
         m_curCount = m_curCount + 1;
         if(m_curCount > 60 * 2)
         {
            PromptControl.getInstance().autoDestroyText("你在大荒漠中迷了路...");
         }
      }
      
      private function cancelSearch(param1:Boolean = true) : void
      {
         stopSearchAnimation();
         KingdomAttackControl.getInstance()._PT_CancelSearch();
         TimeManage.getInstance().remove(updateCountDown);
         if(param1)
         {
            this.windowClose();
            KingdomModule.getInstance().openPanel();
         }
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         m_isInLife = false;
      }
      
      private function stopSearch() : void
      {
         stopSearchAnimation();
         TimeManage.getInstance().remove(updateCountDown);
         m_curCount = 0;
      }
      
      public function receiveSearch() : void
      {
         stopSearch();
         m_enemy.afterSearch();
         visibleBtn("Searched");
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

