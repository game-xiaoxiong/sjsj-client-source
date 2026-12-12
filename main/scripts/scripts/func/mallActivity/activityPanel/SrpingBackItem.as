package func.mallActivity.activityPanel
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.springsignin.SpringSignInData;
   import net.protocol.springsignin.SpringSignInSend;
   import uiComponent.grid.F_absGrid;
   
   public class SrpingBackItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_objItem:Object;
      
      private var m_btnSim:SimpleButton;
      
      private var m_arrReward:Vector.<F_absGrid>;
      
      public function SrpingBackItem(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         m_btnSim = m_mcView["fla_btnGet"];
         m_btnSim.addEventListener("click",onClick);
         m_arrReward = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_arrReward.push(new F_absGrid(_loc1_,m_mcView["fla_mcGrid" + _loc1_]));
            _loc1_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_objItem != null)
         {
            if(int(m_objItem.Ability) == 1)
            {
               ChangeAbilityModule.getInstance().openPanel();
               SpringSignInData.instance.iHunJieIndex = int(m_objItem.Index);
            }
            else
            {
               SpringSignInSend.requestActivityReweard(int(m_objItem.Index));
            }
         }
      }
      
      public function updateItemData(param1:Object) : void
      {
         var _loc3_:int = 0;
         m_objItem = param1;
         if(m_objItem == null)
         {
            m_mcView.visible = false;
            return;
         }
         m_mcView.visible = true;
         var _loc5_:int = int(param1.Count);
         var _loc6_:int = _loc5_ - SpringSignInData.instance.iGoldUseNum;
         if(_loc6_ <= 0)
         {
            _loc6_ = 0;
         }
         m_mcView["fla_txtAllGold"].text = "" + _loc5_;
         m_mcView["fla_txtDtGold"].text = "" + _loc6_;
         if(_loc6_ == 0)
         {
            m_btnSim.filters = [];
            m_btnSim.mouseEnabled = true;
         }
         else
         {
            m_btnSim.filters = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
            m_btnSim.mouseEnabled = false;
         }
         var _loc2_:int = int(param1.RewardId);
         var _loc4_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(_loc4_ && _loc4_.rawList && _loc4_.rawList.length > _loc3_)
            {
               m_arrReward[_loc3_].visible = true;
               m_arrReward[_loc3_].addOrUpdateIcon(_loc4_.rawList[_loc3_]);
            }
            else
            {
               m_arrReward[_loc3_].visible = false;
            }
            _loc3_++;
         }
      }
   }
}

