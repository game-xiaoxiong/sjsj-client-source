package func.taoYuanFuLi
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class OnlineItem
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnGet:SimpleButton;
      
      private var m_mcHad:MovieClip;
      
      private var m_minList:Array = [15,30,45,60];
      
      private var m_data:Object;
      
      private var m_min:int;
      
      public function OnlineItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_grid1 = new F_absGrid(0,m_content["fla_Grid0"]);
         m_grid2 = new F_absGrid(0,m_content["fla_Grid1"]);
         m_btnGet = m_content["fla_btnGet"];
         m_btnGet.addEventListener("click",onGet);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         TaoYuanFuLiSend.requestOnline(m_minList[m_index]);
      }
      
      public function SetData(param1:int) : void
      {
         this.m_min = param1;
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc2_:PropBaseData = null;
         var _loc3_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = TaoYuanFuLiControl.getInstance().m_onlineType;
         m_data = TaoYuanFuLiControl.getInstance().getOnlineReward(m_minList[m_index],_loc4_);
         if(m_data != null)
         {
            _loc1_ = [];
            _loc1_ = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
            _loc2_ = _loc1_[0];
            _loc3_ = _loc1_[1];
            m_grid1.addOrUpdateIcon(_loc2_);
            m_grid2.addOrUpdateIcon(_loc3_);
         }
         m_btnGet.visible = true;
         m_mcHad.visible = false;
         var _loc7_:Array = TaoYuanFuLiControl.getInstance().m_onlineArray;
         if(_loc7_ != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc7_.length)
            {
               if(m_minList[m_index] == _loc7_[_loc5_])
               {
                  m_btnGet.visible = false;
                  m_mcHad.visible = true;
               }
               _loc5_++;
            }
         }
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            if(m_minList[m_index] <= m_min)
            {
               m_btnGet.filters = null;
            }
            _loc6_++;
         }
         if(TaoYuanFuLiControl.getInstance().m_onlineEnd)
         {
            m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

