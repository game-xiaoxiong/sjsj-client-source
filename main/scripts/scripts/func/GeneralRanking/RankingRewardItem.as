package func.GeneralRanking
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   
   public class RankingRewardItem
   {
      
      public static const REWARD_NUM:int = 4;
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var gridList:Vector.<F_absGrid>;
      
      private var rewardList100:Array = [[18412,1],[18414,2],[18416,1],[18033,1]];
      
      private var rewardList500:Array = [[18412,2],[18414,4],[18416,2],[18033,2]];
      
      private var rewardList1200:Array = [[18405,1],[18033,3],[12033,3],[42,1]];
      
      private var rewardList2000:Array = [[18412,3],[18414,6],[18416,3],[42,1]];
      
      private var rewardList3000:Array = [[12058,1],[18414,8],[12033,3],[42,1]];
      
      private var m_currentList:Array = [];
      
      public function RankingRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         gridList = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            gridList.push(new F_absGrid(0,m_content["fla_grid" + _loc1_.toString()]));
            _loc1_++;
         }
         switch(m_index)
         {
            case 0:
               m_currentList = rewardList100;
               break;
            case 1:
               m_currentList = rewardList500;
               break;
            case 2:
               m_currentList = rewardList1200;
               break;
            case 3:
               m_currentList = rewardList2000;
               break;
            case 4:
               m_currentList = rewardList3000;
         }
         this.update(m_currentList);
      }
      
      private function update(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:PropBaseData = null;
         if(param1)
         {
            _loc3_ = 0;
            while(_loc3_ < 4)
            {
               if(param1[_loc3_])
               {
                  _loc2_ = StringUtil.extractStringToIntArray(param1[_loc3_]);
                  _loc4_ = GameData.g_propList.getProp(_loc2_[0]);
                  if(_loc4_)
                  {
                     _loc4_.curHeapNum = _loc2_[1];
                  }
                  gridList[_loc3_].addOrUpdateIcon(_loc4_);
                  gridList[_loc3_].visible = true;
               }
               else
               {
                  gridList[_loc3_].visible = false;
               }
               _loc3_++;
            }
         }
      }
   }
}

