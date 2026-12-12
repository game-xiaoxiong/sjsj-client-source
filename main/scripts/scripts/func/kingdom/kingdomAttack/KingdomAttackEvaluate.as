package func.kingdom.kingdomAttack
{
   import cfg.constCFG;
   import control.TimeManage;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.nation.UnitedNationsXMLData;
   import ui.commonComponent.CommonWindow;
   
   public class KingdomAttackEvaluate extends CommonWindow
   {
      
      private var m_txtFoodGet:TextField;
      
      private var m_txtStoneGet:TextField;
      
      private var m_txtReputationPlus:TextField;
      
      private var m_txtReputationSub:TextField;
      
      private var m_mcMyNation:MovieClip;
      
      private var m_mcEnemyNation:MovieClip;
      
      private var m_txtMyName:TextField;
      
      private var m_txtEnemyName:TextField;
      
      private var m_txtCountDown:TextField;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_txtMyNation:TextField;
      
      private var m_txtEnemyNation:TextField;
      
      private var m_txtDurationOld:TextField;
      
      private var m_txtDurationNow:TextField;
      
      private var m_countDown:int;
      
      private var m_closeCallback:Function;
      
      public function KingdomAttackEvaluate(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function set closeCallback(param1:Function) : void
      {
         m_closeCallback = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtCountDown = m_mainView["fla_txtCountDown"];
         m_txtEnemyName = m_mainView["fla_txtEnemyName"];
         m_txtFoodGet = m_mainView["fla_txtFoodGet"];
         m_txtStoneGet = m_mainView["fla_txtStoneGet"];
         m_txtMyName = m_mainView["fla_txtMyName"];
         m_txtReputationPlus = m_mainView["fla_txtPlus"];
         m_txtReputationSub = m_mainView["fla_txtSub"];
         m_btnConfirm = m_mainView["fla_btnClose"];
         m_txtDurationOld = m_mainView["fla_txtDurationOld"];
         m_txtDurationNow = m_mainView["fla_txtDurationNow"];
         m_txtMyNation = m_mainView["fla_txtMyNation"];
         m_txtEnemyNation = m_mainView["fla_txtEnemyNation"];
         m_mcMyNation = m_mainView["fla_mcMyNationFlag"];
         m_mcEnemyNation = m_mainView["fla_mcEnemyNationFlag"];
         m_btnConfirm.addEventListener("click",onConfirmClick);
         m_txtCountDown.mouseEnabled = false;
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
      
      private function onConfirmClick(param1:MouseEvent = null) : void
      {
         TimeManage.getInstance().remove(updateTxt);
         stopAnimation("Win");
         this.hide();
         m_closeCallback();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomAttack";
         mainViewClass = "KingdomAttack_Mc_Result";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc3_:int = 0;
         super.updateWhenShow();
         var _loc1_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc4_:WallBuildingData = KingdomAttackControl.getInstance().curWallData;
         if(_loc4_.pid == GameData.me.id)
         {
            onConfirmClick();
            return;
         }
         if(_loc1_ == null || _loc4_ == null)
         {
            return;
         }
         var _loc2_:Number = checkIsHatred(_loc1_.camp,_loc4_.camp) ? 1.4 : 1;
         m_countDown = 10;
         updateTxt();
         TimeManage.getInstance().add(1000,updateTxt);
         m_txtMyName.text = GameData.me.name;
         m_txtEnemyName.text = _loc4_.playerName;
         if(_loc4_.curSoul == null)
         {
            _loc3_ = 60 - _loc4_.level;
         }
         else
         {
            _loc3_ = int(_loc4_.curSoul.soulBallLv);
         }
         m_txtFoodGet.text = KingdomAttackConfigData.getInstance().getWinRes_attack(34,_loc1_.level,_loc4_.level,_loc3_,_loc2_).toString();
         m_txtStoneGet.text = KingdomAttackConfigData.getInstance().getWinRes_attack(33,_loc1_.level,_loc4_.level,_loc3_,_loc2_).toString();
         m_txtReputationPlus.text = "+10";
         m_txtReputationSub.text = checkIsHatred(_loc1_.camp,_loc4_.camp) ? "-4" : "-2";
         m_txtMyNation.text = constCFG.NationName[GameData.me.country];
         m_txtEnemyNation.text = constCFG.NationName[_loc4_.camp];
         m_mcMyNation.gotoAndStop(GameData.me.country);
         m_mcEnemyNation.gotoAndStop(_loc4_.camp);
         m_txtDurationOld.text = _loc4_.duration + "%";
         if(_loc4_.duration == 0)
         {
            m_txtDurationNow.text = "0%";
         }
         else
         {
            m_txtDurationNow.text = _loc4_.duration - KingdomAttackConfigData.getInstance().getLoseDuration_defense() + "%";
         }
         playeAnimation("Win");
      }
      
      private function checkIsHatred(param1:int, param2:int) : Boolean
      {
         if(UnitedNationsXMLData.getInstance().getHatredInfoById(param1) && UnitedNationsXMLData.getInstance().getHatredInfoById(param1).hatredList)
         {
            return UnitedNationsXMLData.getInstance().getHatredInfoById(param1).hatredList.indexOf(param2) != -1;
         }
         return false;
      }
      
      private function updateTxt() : void
      {
         m_countDown = m_countDown - 1;
         if(m_countDown < 0)
         {
            onConfirmClick();
         }
         m_txtCountDown.text = m_countDown.toString();
      }
   }
}

