package func.hell.hellMap.featsreward
{
   import data.PackRewardConfigDataItem;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class FeatsRewardItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtDes:F_label;
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      private var m_iIndex:int;
      
      public function FeatsRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcItem = param1;
         m_iIndex = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         m_txtName = new F_label(m_mcItem["fla_txtRewardName"]);
         m_txtDes = new F_label(m_mcItem["fla_txtDes"]);
         m_vecReward = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecReward.push(new F_absGrid(_loc1_,m_mcItem["fla_mcIcon" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function updateData(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc9_:* = null;
         var _loc8_:PackRewardConfigDataItem = null;
         if(param1 + 4 > HellMapLevelConfigData.getInstance().getDicLength())
         {
            param1 -= param1 + 4 - HellMapLevelConfigData.getInstance().getDicLength();
         }
         var _loc11_:int = param1 + m_iIndex - 1;
         var _loc2_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItem(_loc11_);
         if(_loc2_ == null)
         {
            m_mcItem.visible = false;
            return;
         }
         m_mcItem.visible = true;
         m_txtName.text = _loc2_.titleName;
         m_txtDes.text = _loc2_.reputationStart + "~" + _loc2_.reputationEnd + "功勋";
         var _loc6_:int = HellMapControl.getInstance().funcData.camp;
         if(_loc6_ <= 0)
         {
            return;
         }
         if(_loc2_.packItemVec[_loc6_ - 1])
         {
            _loc8_ = _loc2_.packItemVec[_loc6_ - 1];
            for each(var _loc10_:F_absGrid in m_vecReward)
            {
               if(_loc8_.rawList.length > _loc4_)
               {
                  if(_loc8_.rawList[_loc4_])
                  {
                     _loc10_.addOrUpdateIcon(_loc8_.rawList[_loc4_]);
                     _loc10_.visible = true;
                  }
               }
               else
               {
                  _loc10_.visible = false;
               }
               _loc4_++;
            }
         }
         var _loc7_:int = HellMapControl.getInstance().funcData.reputation;
         var _loc5_:int = _loc2_.reputationStart;
         var _loc3_:int = _loc2_.reputationEnd;
         if(_loc7_ >= _loc5_ && _loc7_ < _loc3_)
         {
            m_mcItem.filters = [new GlowFilter(16711680,1,8,8,5,1)];
         }
         else
         {
            m_mcItem.filters = [];
         }
      }
   }
}

