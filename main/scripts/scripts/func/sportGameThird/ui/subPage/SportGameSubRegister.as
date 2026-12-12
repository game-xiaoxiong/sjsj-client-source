package func.sportGameThird.ui.subPage
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.anniversary2.Anniversary2Controller;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.nation.UnitedNationsModule;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportAttendData;
   import func.sportGameThird.protocal.SportSend;
   import net.protocol.nation.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonCheckBoxGroup;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class SportGameSubRegister extends CommonSubUI
   {
      
      private var m_checkBoxGroup:CommonCheckBoxGroup;
      
      private var m_btnJoin:SimpleButton;
      
      private var m_btnChange:SimpleButton;
      
      private var m_btnRandom:SimpleButton;
      
      private var m_btnRule:SimpleButton;
      
      private var m_data:SportAttendData;
      
      private var m_mcIsCurVec:Vector.<MovieClip>;
      
      private var m_mcChooseItemVec:Vector.<MovieClip>;
      
      private var m_mcRedot:MovieClip;
      
      private var m_cardList:Vector.<SportGameSubCardItem>;
      
      private var m_mcMyGuo:MovieClip;
      
      private var m_guo:MovieClip;
      
      private var m_mcTip:MovieClip;
      
      private var m_mcReward:MovieClip;
      
      private var m_mcRewardBg:MovieClip;
      
      private var m_mcRewardExchange:MovieClip;
      
      private var m_grid:F_absGrid;
      
      public function SportGameSubRegister(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mcRedot = m_content["fla_mcRedot"];
         m_mcRedot.visible = false;
         m_btnJoin = m_content["fla_btnJoin"];
         m_btnJoin.visible = false;
         m_btnRandom = m_content["fla_btnRandom"];
         m_btnRule = m_content["fla_btnRule"];
         m_btnRandom.visible = false;
         m_btnChange = m_content["fla_btnChange"];
         m_btnChange.visible = false;
         m_btnChange.addEventListener("click",onUIClick);
         m_btnJoin.addEventListener("click",onUIClick);
         m_btnRandom.addEventListener("click",onUIClick);
         m_btnRule.addEventListener("click",onUIClick);
         m_data = SportGameThirdControl.getInstance().dataAttend;
         m_cardList = new Vector.<SportGameSubCardItem>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_cardList.push(new SportGameSubCardItem(m_content["fla_mcCardItem" + (_loc2_ + 1)] as MovieClip,_loc2_ + 1));
            _loc2_++;
         }
         m_mcMyGuo = m_content["fla_mcMyGuo"];
         m_mcMyGuo.visible = false;
         m_guo = m_mcMyGuo["fla_guo"];
         m_guo.gotoAndStop(1);
         m_mcTip = m_content["fla_mcTip"];
         m_mcReward = m_content["fla_mcReward"];
         m_mcRewardBg = m_mcReward["fla_mcRewardBg"];
         m_mcRewardBg.gotoAndStop(1);
         m_mcRewardExchange = m_mcReward["fla_mcExchanged"];
         m_mcRewardExchange.visible = false;
         m_grid = new F_absGrid(0,m_mcReward["fla_grid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(23010);
         _loc1_.curHeapNum = 10;
         m_grid.addOrUpdateIcon(_loc1_);
         m_grid.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         SportSend.requestGetAttendReward();
      }
      
      private function onUIClick(param1:MouseEvent) : void
      {
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("决赛已结束，无法报名");
            return;
         }
         switch(param1.currentTarget)
         {
            case m_btnJoin:
               commitChoice();
               break;
            case m_btnRandom:
               commitRandom();
               break;
            case m_btnRule:
               SportGameThirdControl.getInstance().openPanel(2);
               break;
            case m_btnChange:
               Anniversary2Controller.instance.openPanel();
         }
      }
      
      private function commitRandom() : void
      {
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var goKingdom:* = function():void
         {
            KingdomModule.getInstance().openPanel();
         };
         if(KingdomDataControl.kingdom_status == 1)
         {
            _msg = "你还未收复城池，还不能报名武运会。";
            _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4);
            _prompt.yesLabel = "马上收复";
            _prompt.noLabel = "以后再说";
            _prompt.yesCallBack = goKingdom;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            Send.requestEnterNation(0,1);
         }
      }
      
      private function commitChoice() : void
      {
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         unVisibleUI();
         var _loc2_:Boolean = SportGameThirdControl.getInstance().dataAttend.hasGot;
         var _loc1_:int = int(UnitedNationsModule.getInstance().priData[1]);
         if(!_loc2_)
         {
            m_btnJoin.visible = true;
            m_btnRandom.visible = true;
            m_btnChange.visible = false;
         }
         else
         {
            m_btnJoin.visible = false;
            m_btnRandom.visible = false;
         }
         if(_loc1_ - 1 >= 0 && _loc1_ - 1 <= 3)
         {
         }
         this.update();
      }
      
      private function unVisibleUI() : void
      {
         m_btnChange.visible = false;
         m_btnJoin.visible = false;
         m_btnRandom.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SportGameThirdAttend_Mc";
         m_resourceName = "SportGameThirdAttend";
      }
      
      public function update() : void
      {
         m_mcRewardBg.gotoAndStop(1);
         var _loc3_:int = SportGameThirdControl.getInstance().m_selectGuo;
         var _loc1_:int = SportGameThirdControl.getInstance().m_selectPos;
         var _loc2_:int = SportGameThirdControl.getInstance().m_isGet;
         m_mcTip.visible = _loc1_ = 0;
         m_mcRewardExchange.visible = _loc2_ == 1;
         m_mcMyGuo.visible = _loc3_ > 0;
         if(_loc3_ > 0)
         {
            m_guo.gotoAndStop(_loc3_);
         }
         this.updateAnimation();
         if(_loc2_ != 1 && _loc3_ != 0)
         {
            m_mcRewardBg.gotoAndStop(2);
         }
      }
      
      public function updateAnimation() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardList[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

