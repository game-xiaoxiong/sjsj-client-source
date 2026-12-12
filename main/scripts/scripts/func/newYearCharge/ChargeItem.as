package func.newYearCharge
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class ChargeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_state:int = 0;
      
      public function ChargeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_grid1"]);
         m_grid1 = new F_absGrid(0,m_content["fla_grid2"]);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_btnGet = m_content["fla_btnGet"];
         m_btnGet.addEventListener("click",onBtnClick);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
      }
      
      public function update() : void
      {
         var _loc6_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc1_:Object = NewYearChargeControl.getInstance().getDataById(m_index);
         if(_loc1_ != null)
         {
            _loc6_ = StringUtil.extractStringToArrayInArray(_loc1_["Reward"]);
            _loc5_ = GameData.g_propList.getProp(_loc6_[0][0]);
            _loc5_.curHeapNum = _loc6_[0][1];
            m_grid.addOrUpdateIcon(_loc5_);
            _loc3_ = GameData.g_propList.getProp(_loc6_[1][0]);
            _loc3_.curHeapNum = _loc6_[1][1];
            m_grid1.addOrUpdateIcon(_loc3_);
         }
         var _loc2_:Array = NewYearChargeControl.getInstance().m_signList;
         this.m_state = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_] == m_index)
            {
               this.m_state = 1;
            }
            _loc4_++;
         }
         m_btnGet.visible = true;
         m_mcRedPoint.visible = false;
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         if(this.m_state)
         {
            m_btnGet.visible = false;
            m_mcHad.visible = true;
         }
         else
         {
            m_mcHad.visible = false;
            if(NewYearChargeControl.getInstance().m_signDay >= m_index && NewYearChargeControl.getInstance().m_isOpen)
            {
               m_mcRedPoint.visible = true;
               m_btnGet.filters = null;
            }
         }
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         if(NewYearChargeControl.getInstance().m_isOpen == 0)
         {
            PromptControl.getInstance().autoDestroyText("未解锁充值好礼");
            return;
         }
         NewYearChargeSend.requestGetReward(m_index);
      }
   }
}

