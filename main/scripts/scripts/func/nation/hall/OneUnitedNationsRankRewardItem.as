package func.nation.hall
{
   import data.GameData;
   import data.newTask.NewTaskOneReward;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.nation.UnitedNationsXMLData;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class OneUnitedNationsRankRewardItem
   {
      
      private static const REWARD_COUNT:int = 3;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_textDescribe:F_label;
      
      private var m_textTitle:F_label;
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      public function OneUnitedNationsRankRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_rewardVec.push(new F_absGrid(_loc1_,m_content["fla_mcReward" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         m_textTitle = new F_label(m_content["fla_textTitle"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc2_:NewTaskOneReward = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:UnitedNationsRankRewardInfo = UnitedNationsXMLData.getInstance().getRankRewardById(this.m_index);
         if(_loc1_.lowLimit == 0)
         {
            this.m_textDescribe.text = "上周获得过国家贡献值";
         }
         else
         {
            this.m_textDescribe.text = "上周国家贡献超越了" + _loc1_.lowLimit + "%玩家";
         }
         this.m_textTitle.text = _loc1_.describe;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = _loc1_.getRewardByIndex(_loc3_ + 1);
            if(!_loc2_)
            {
               m_rewardVec[_loc3_].visible = false;
            }
            else
            {
               m_rewardVec[_loc3_].visible = true;
               _loc4_ = GameData.g_propList.getProp(_loc2_.id);
               if(_loc4_)
               {
                  _loc4_.curHeapNum = _loc2_.num;
                  m_rewardVec[_loc3_].addOrUpdateIcon(_loc4_);
               }
               else
               {
                  m_rewardVec[_loc3_].addOrUpdateIcon(null);
               }
            }
            _loc3_++;
         }
      }
   }
}

