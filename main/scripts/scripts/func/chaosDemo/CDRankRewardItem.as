package func.chaosDemo
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   
   public class CDRankRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      public function CDRankRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         init();
      }
      
      private function init() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = ChaosDemoControl.getInstance().getRankRewardById(m_index);
         var _loc2_:Vector.<PropBaseData> = StringUtil.readRewardVecFromXML(_loc1_["Reward"]);
         m_gridVec = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_gridVec.push(new F_absGrid(_loc3_ + 1,m_content["fla_grid" + (_loc3_ + 1)] as MovieClip));
            m_gridVec[_loc3_].addOrUpdateIcon(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
   }
}

