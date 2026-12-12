package func.ThirteenHours.TimeTravelCorridor
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.ThirteenHours.ThirteenHoursControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class TimeTravelEventCard extends CommonWindow
   {
      
      private var m_mcType:MovieClip;
      
      private var m_mcBuffType:MovieClip;
      
      private var m_txtEvent:TextField;
      
      private var m_txtDesc:TextField;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var ATTR:Array = ["攻击","暴击","回蓝","防御","速度","减CD"];
      
      private var m_titleString:Array = ["战斗事件","战斗事件","逃跑事件","休息事件","宝箱","商店","神秘事件","终局"];
      
      private var m_contentString:Array = ["遭遇敌人，即将进入一场战斗。","遭遇敌人，即将进入一场艰难的战斗。","遭遇神秘强敌，拼尽全力也无法战胜。全部武魂扣除25%的血量。","在夜幕降临之前，你找到了一处落脚点，正好供武魂休整一番。","","一只猫...？它向你提出了用时空币进行交易的请求。","草草马突然窜出来，将你带去了一个未知的地方。","你们的冒险故事终于迎来了结尾。"];
      
      private var m_pointType:int = 1;
      
      private var m_obj:Object;
      
      private var m_rewardType:int;
      
      private var m_attr:int;
      
      public function TimeTravelEventCard()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcType = m_mainView["fla_mcEventType"];
         m_mcType.gotoAndStop(1);
         m_mcBuffType = m_mainView["fla_mcBuffType"];
         m_mcBuffType.gotoAndStop(1);
         m_mcBuffType.visible = false;
         m_txtEvent = m_mainView["fla_txtEvent"];
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_rewardVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_rewardVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_btnCancle = m_mainView["fla_btnCancle"];
         m_btnCancle.visible = false;
         m_btnCancle.addEventListener("click",onCancle);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         this.hide();
         switch(m_pointType - 1)
         {
            case 0:
            case 1:
            case 7:
               _loc2_ = int(m_obj["Values"]);
               TimeTravelCorridorControl.getInstance().closePanel();
               ThirteenHoursControl.getInstance().closePanel();
               AdventureMapContorl.getInstance().openToPass(_loc2_);
               break;
            case 2:
               break;
            case 3:
               TimeTravelCorridorControl.getInstance().openBedPanel();
               break;
            case 4:
               break;
            case 5:
               TimeTravelCorridorControl.getInstance().openShopPanel();
               break;
            case 6:
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeTravelCorridor";
         mainViewClass = "SJ_TimeTravelCorridor_TipCard";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         m_rewardVec[1].visible = false;
         m_obj = TimeTravelCorridorControl.getInstance().getPassLineEventDataById(m_pointType);
         m_rewardType = TimeTravelCorridorControl.getInstance().m_rewardType;
         m_attr = TimeTravelCorridorControl.getInstance().m_rewardAttr;
         if(m_rewardType == 7)
         {
            _loc1_ = GameData.g_propList.getProp(23002);
            _loc1_.curHeapNum = m_attr;
            m_rewardVec[1].addOrUpdateIcon(_loc1_);
            m_rewardVec[1].visible = m_pointType == 5;
            m_contentString[4] = "";
            m_mcType.visible = true;
            m_mcBuffType.visible = false;
         }
         else if(m_rewardType != 0)
         {
            m_rewardVec[1].addOrUpdateIcon(null);
            m_rewardVec[1].visible = false;
            m_contentString[4] = "  获得" + ATTR[m_rewardType - 1] + "+" + m_attr;
            m_mcBuffType.visible = TimeTravelCorridorControl.getInstance().m_curEventType == 5;
            m_mcBuffType.gotoAndStop(m_rewardType);
         }
         m_mcType.visible = TimeTravelCorridorControl.getInstance().m_curEventType != 5 && m_rewardType != 7;
         m_mcType.gotoAndStop(m_pointType);
         m_txtEvent.text = m_titleString[m_pointType - 1];
         m_txtDesc.text = m_contentString[m_pointType - 1];
         m_btnCancle.visible = m_pointType == 1 || m_pointType == 2 || m_pointType == 8;
      }
      
      public function setEvent(param1:int) : void
      {
         m_pointType = param1;
         this.update();
      }
   }
}

