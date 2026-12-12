package func.springsignin
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.springsignin.SpringSignInSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class SignItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_grid:F_absGrid;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      public function SignItem(param1:int, param2:MovieClip)
      {
         super();
         m_mcItem = param2;
         m_iIndex = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         _loc1_ = SpringSignInData.instance.getDayInfoByDay(m_iIndex + 1);
         _loc2_ = int(_loc1_.RewardId);
         m_grid = new F_absGrid(0,m_mcItem["fla_mcGrid"]);
         var _loc3_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(_loc2_);
         if(_loc3_ && _loc3_.rawList && _loc3_.rawList.length > 0)
         {
            m_grid.visible = true;
            m_grid.addOrUpdateIcon(_loc3_.rawList[0]);
         }
         else
         {
            m_grid.visible = false;
         }
         m_btnGet = new F_button(m_mcItem["fla_btnGet"]);
         m_btnGet.addEventListener("click",onClcik);
         m_mcHasGet = m_mcItem["fla_mcGetItemOver"];
         updateItem();
      }
      
      private function onClcik(param1:MouseEvent) : void
      {
         SpringSignInSend.sendHandleRequest("get",m_iIndex + 1);
      }
      
      public function onReward() : void
      {
         m_btnGet.enabled = false;
         m_mcHasGet.visible = true;
      }
      
      public function updateItem() : void
      {
         if(m_btnGet == null)
         {
            return;
         }
         var _loc1_:int = SpringSignInData.instance.isCanGetRewardByIndex(m_iIndex + 1);
         if(_loc1_ == 0)
         {
            m_btnGet.enabled = false;
            m_mcHasGet.visible = false;
         }
         else if(_loc1_ == 1)
         {
            m_btnGet.enabled = true;
            m_mcHasGet.visible = false;
         }
         else
         {
            m_btnGet.enabled = false;
            m_mcHasGet.visible = true;
         }
      }
   }
}

