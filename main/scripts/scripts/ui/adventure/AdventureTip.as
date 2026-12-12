package ui.adventure
{
   import cfg.Global;
   import data.Adventure.AdventureGroup;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapConfigData;
   import func.hell.hellMap.data.HellMapConfigDataItem;
   import func.hell.hellMap.data.HellMapData;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class AdventureTip extends Sprite
   {
      
      private var m_view:MovieClip;
      
      private var m_contenter:MovieClip;
      
      private var m_title:F_label;
      
      private var m_desc:F_label;
      
      private var m_condition:F_label;
      
      private var m_slotVec:Vector.<F_absGrid>;
      
      private var m_data:AdventureGroup;
      
      public function AdventureTip()
      {
         super();
         initUI();
         mouseEnabled = false;
         mouseChildren = false;
      }
      
      private function initUI() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:int = 0;
         var _loc2_:String = null;
         m_view = Global.g_ResourcesManager.getResForDisObj("SJ_Adventure_ButtonTips") as MovieClip;
         m_slotVec = new Vector.<F_absGrid>();
         m_contenter = m_view["fla_mcContent"];
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = "fla_mcSlot" + _loc1_.toString();
            _loc3_ = new F_absGrid(0,m_contenter[_loc2_]);
            m_slotVec.push(_loc3_);
            _loc1_++;
         }
         m_title = new F_label(m_contenter["fla_txtTitle"]);
         m_desc = new F_label(m_contenter["fla_txtLevelScription"]);
         m_condition = new F_label(m_contenter["fla_txtConditionScription"]);
         addChild(m_view);
      }
      
      public function update(param1:AdventureGroup) : void
      {
         var _loc4_:int = 0;
         var _loc5_:HellMapConfigDataItem = null;
         var _loc3_:String = null;
         m_data = param1;
         m_title.text = m_data.groupName;
         var _loc2_:HellMapData = HellMapControl.getInstance().funcData;
         m_condition.text = m_data.openDesc;
         if(HellMapConfigData.getInstance().checkIsHellGroup(param1.groupId))
         {
            if(_loc2_.camp == 0)
            {
               _loc4_ = 1;
            }
            else
            {
               _loc4_ = _loc2_.camp;
            }
            _loc5_ = HellMapConfigData.getInstance().getItem(HellMapControl.getInstance().curOverPoint);
            _loc3_ = "\n功勋至少达到 " + _loc5_.reputation;
            if(_loc5_.reputation > 0)
            {
               m_condition.text += _loc3_;
            }
         }
         m_desc.text = m_data.tipDesc;
         updateReward();
      }
      
      private function updateReward() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:int = 0;
         var _loc1_:* = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc3_ = m_slotVec[_loc2_];
            _loc3_.addOrUpdateIcon(null);
            _loc2_++;
         }
      }
   }
}

