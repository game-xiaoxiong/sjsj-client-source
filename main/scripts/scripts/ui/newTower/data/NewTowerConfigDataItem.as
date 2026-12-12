package ui.newTower.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class NewTowerConfigDataItem
   {
      
      private var m_layer:int;
      
      private var m_bigRewardVec1:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_bigRewardVec2:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_bigRewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      private var m_yestRewardVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function NewTowerConfigDataItem(param1:Object)
      {
         super();
         if(CommonUtils.checkHasOwnProperties(param1,["Layer","YestReward"]))
         {
            this.m_layer = int(param1["Layer"]);
            readPropList(m_bigRewardVec1,param1["RewardList1"]);
            readPropList(m_bigRewardVec2,param1["RewardList2"]);
            readPropList(m_yestRewardVec,param1["YestReward"]);
            if(m_bigRewardVec1.length > 0)
            {
               m_bigRewardVec.push(m_bigRewardVec1[0]);
            }
            if(m_bigRewardVec2.length > 0)
            {
               m_bigRewardVec.push(m_bigRewardVec2[0]);
            }
         }
         else
         {
            PromptControl.getInstance().debugText("新卧龙塔配置数据有误");
         }
      }
      
      public function get yestRewardVec() : Vector.<PropBaseData>
      {
         return m_yestRewardVec;
      }
      
      public function get bigRewardVec() : Vector.<PropBaseData>
      {
         return m_bigRewardVec;
      }
      
      public function get layer() : int
      {
         return m_layer;
      }
      
      private function readPropList(param1:Vector.<PropBaseData>, param2:String) : void
      {
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc4_:PropBaseData = null;
         _loc3_ = StringUtil.extractStringToArray(param2,";");
         for each(var _loc5_:String in _loc3_)
         {
            _loc6_ = StringUtil.extractStringToIntArray(_loc5_);
            _loc4_ = GameData.g_propList.getProp(_loc6_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc6_[1];
               param1.push(_loc4_);
            }
         }
      }
   }
}

