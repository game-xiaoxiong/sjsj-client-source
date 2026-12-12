package ui.soul.soulForce
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class QuickBuySoulForceCrystal extends F_window
   {
      
      private var m_itemVector:Vector.<SoulForceCryStal>;
      
      private var m_list:Array;
      
      public function QuickBuySoulForceCrystal(param1:Array = null)
      {
         m_list = param1;
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SoulForceCrystal"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:String = null;
         var _loc3_:SoulForceCryStal = null;
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_QuickBuy_SoulForceCrystal") as MovieClip;
         m_itemVector = new Vector.<SoulForceCryStal>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = "fla_mcItem" + _loc2_.toString();
            _loc3_ = new SoulForceCryStal(m_mainView[_loc1_],1015 + _loc2_);
            m_itemVector.push(_loc3_);
            _loc2_++;
         }
         super.createChildren();
         updateIcon(m_list);
      }
      
      public function updateIcon(param1:Array = null) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc5_:Array = null;
         var _loc4_:SoulForceCryStal = null;
         var _loc3_:int = 0;
         if(m_itemVector)
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(SoulModel.getInstance().curShowSoul.itemId);
            if(_loc2_.soulballItem && _loc2_.soulballItem.length > 0)
            {
               _loc5_ = _loc2_.soulballItem;
            }
            else
            {
               _loc5_ = [1016,1017,1018];
            }
            if(param1)
            {
               _loc5_ = [2401,2402,2403];
            }
            _loc3_ = 1;
            while(_loc3_ <= _loc5_.length)
            {
               _loc4_ = m_itemVector[_loc3_ - 1];
               _loc4_.updateData(_loc5_[_loc3_ - 1]);
               _loc3_++;
            }
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
   }
}

