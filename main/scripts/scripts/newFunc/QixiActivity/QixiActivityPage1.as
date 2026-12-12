package newFunc.QixiActivity
{
   import control.TimeManage;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.adventure.AdventureMapContorl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class QixiActivityPage1
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGO1:F_button;
      
      private var m_btnGO2:F_button;
      
      private var m_btnGO3:F_button;
      
      private var m_btnCost:F_button;
      
      private var m_btnReward:F_button;
      
      private var m_gridCost1:F_absGrid;
      
      private var m_txtCost1:F_label;
      
      private var m_txtCost2:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_gridCost2:F_absGrid;
      
      private var m_gridReward:F_absGrid;
      
      private var m_grid:F_absGrid;
      
      private var m_ImageList:Array;
      
      private var m_LineList:Vector.<MovieClip>;
      
      private var m_rewardArr:Array = [[18504,1],[18503,5]];
      
      public function QixiActivityPage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_btnGO1 = new F_button(m_content["fla_btnGO1"] as SimpleButton);
         m_btnGO1.addEventListener("click",onClick);
         m_btnGO2 = new F_button(m_content["fla_btnGO2"] as SimpleButton);
         m_btnGO2.addEventListener("click",onClick);
         m_btnGO3 = new F_button(m_content["fla_btnGO3"] as SimpleButton);
         m_btnGO3.addEventListener("click",onClick);
         m_btnGO3.visible = false;
         m_gridCost1 = new F_absGrid(0,m_content["fla_gridCost1"] as MovieClip);
         m_gridCost2 = new F_absGrid(0,m_content["fla_gridCost2"] as MovieClip);
         m_txtTime = new F_label(m_content["fla_txtTime"] as TextField);
         m_btnCost = new F_button(m_content["fla_btnWeave"] as SimpleButton);
         m_btnCost.addEventListener("click",onClick);
         m_btnReward = new F_button(m_content["fla_btnExchange"] as SimpleButton);
         m_btnReward.addEventListener("click",onClick);
         m_gridReward = new F_absGrid(0,m_content["fla_gridReward"] as MovieClip);
         m_grid = new F_absGrid(0,m_content["fla_grid"] as MovieClip);
         m_txtCost1 = new F_label(m_content["fla_gridCost1"]["fla_txtNum"] as TextField);
         m_txtCost2 = new F_label(m_content["fla_gridCost2"]["fla_txtNum"] as TextField);
         m_ImageList = [];
         m_LineList = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            if(_loc1_ < 6)
            {
               m_ImageList.push(new QixiActivityAvatar(m_content["fla_mcImage" + _loc1_],_loc1_ + 1));
            }
            m_LineList.push(m_content["fla_mc" + _loc1_]);
            _loc1_++;
         }
         update();
      }
      
      public function update() : void
      {
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         clean();
         var _loc9_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc6_:int = QixiActivityControl.getInstance().cdTime - _loc9_;
         if(_loc6_ > 0)
         {
            m_btnReward.enabled = false;
            m_txtTime.visible = true;
            TimeManage.getInstance().add(1000,updateRefreshTime);
         }
         else
         {
            m_txtTime.visible = false;
            m_btnReward.enabled = true;
            _loc10_ = QixiActivityControl.getInstance().cdRet;
            if(_loc10_ == 0)
            {
               m_btnCost.enabled = true;
               m_btnReward.enabled = false;
            }
            else
            {
               _loc7_ = GameData.g_propList.getProp(m_rewardArr[_loc10_ - 1][0]);
               _loc7_.curHeapNum = m_rewardArr[_loc10_ - 1][1];
               m_gridReward.addOrUpdateIcon(_loc7_);
            }
         }
         var _loc8_:Array = QixiActivityControl.getInstance().avatarArr;
         if(_loc8_)
         {
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               m_ImageList[_loc3_].setdata(_loc8_[_loc3_]);
               _loc3_++;
            }
         }
         var _loc1_:int = QixiActivityControl.getInstance().redLine;
         _loc7_ = GameData.g_propList.getProp(18504);
         _loc7_.curHeapNum = _loc1_;
         m_grid.addOrUpdateIcon(_loc7_);
         if(_loc1_)
         {
            m_grid.content.filters = null;
         }
         else
         {
            m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_gridCost1.addOrUpdateIconByPropId(18505);
         m_txtCost1.text = QixiActivityControl.getInstance().getResNum(18505) + "/1";
         m_gridCost2.addOrUpdateIconByPropId(18506);
         m_txtCost2.text = QixiActivityControl.getInstance().getResNum(18506) + "/1";
         var _loc2_:Array = QixiActivityControl.getInstance().lineArr;
         if(_loc2_ && _loc2_.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = QixiActivityControl.getInstance().twoSelectPoint(_loc2_[_loc4_][0],_loc2_[_loc4_][1]);
               m_LineList[_loc5_].visible = true;
               m_ImageList[_loc2_[_loc4_][0] - 1].showAvatar();
               m_ImageList[_loc2_[_loc4_][1] - 1].showAvatar();
               _loc4_++;
            }
         }
         else
         {
            m_LineList[0].visible = true;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_btnGO1:
               QixiActivityControl.getInstance().closePanel();
               AdventureMapContorl.getInstance().openToPass(108602);
               break;
            case m_btnGO2:
               QixiActivityControl.getInstance().closePanel();
               AdventureMapContorl.getInstance().openToPass(199802);
               break;
            case m_btnGO3:
               trace(3);
               break;
            case m_btnCost:
               QixiActivitySend.requestRedLineLinkWeave();
               break;
            case m_btnReward:
               QixiActivitySend.requestRedLineLinkWeaveReward();
         }
      }
      
      private function clean() : void
      {
         var _loc1_:int = 0;
         m_btnCost.enabled = false;
         m_gridReward.addOrUpdateIcon(null);
         QixiActivityControl.getInstance().selectId = 0;
         QixiActivityControl.getInstance().firstSelect = 0;
         QixiActivityControl.getInstance().secondSelect = 0;
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            if(_loc1_ < 6)
            {
               m_ImageList[_loc1_].unselect();
            }
            m_LineList[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function updateRefreshTime() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc1_:int = QixiActivityControl.getInstance().cdTime - _loc2_;
         if(_loc1_ > 0)
         {
            m_txtTime.htmlText = DateManage.getInstance().getChangeTimeFormat(_loc1_);
         }
         else
         {
            QixiActivitySend.requestRedLineData();
            TimeManage.getInstance().remove(updateRefreshTime);
         }
      }
   }
}

