package ui.room.Speed
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SpeedRewardItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtDes:F_label;
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      public function SpeedRewardItem(param1:MovieClip)
      {
         super();
         m_mcItem = param1;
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
      
      public function updateData(param1:SpeedRewardItemData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         if(param1 == null)
         {
            m_mcItem.visible = false;
            return;
         }
         m_mcItem.visible = true;
         m_txtName.text = param1.name;
         m_txtDes.text = param1.des;
         var _loc2_:Array = param1.reward;
         for each(var _loc5_:F_absGrid in m_vecReward)
         {
            if(_loc2_.length > _loc3_)
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_[_loc3_][0]);
               _loc4_.curHeapNum = int(_loc2_[_loc3_][1]);
               _loc5_.addOrUpdateIcon(_loc4_);
               _loc5_.visible = true;
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc3_++;
         }
      }
   }
}

