package data.equip
{
   import cfg.Global;
   import data.ActionData;
   import utils.StringUtil;
   
   public class IconActDataControl
   {
      
      private static var g_instance:IconActDataControl;
      
      private var m_actList:Array = [];
      
      public function IconActDataControl()
      {
         super();
      }
      
      public static function getInstance() : IconActDataControl
      {
         if(!g_instance)
         {
            g_instance = new IconActDataControl();
         }
         return g_instance;
      }
      
      private function getEmptyAction() : ActionData
      {
         var _loc1_:ActionData = new ActionData();
         _loc1_.m_id = 1;
         _loc1_.m_rid = 1;
         _loc1_.m_cName = "SJ_Common_ProxyIcon";
         _loc1_.m_fNum = 1;
         _loc1_.m_width = 32;
         _loc1_.m_height = 32;
         _loc1_.m_dIval = [240];
         _loc1_.m_x = 18;
         _loc1_.m_y = 34;
         return _loc1_;
      }
      
      public function getIconAct(param1:int) : ActionData
      {
         var _loc4_:ActionData = null;
         if(Boolean(this.m_actList[param1]))
         {
            return this.m_actList[param1];
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("Act_Icon");
         var _loc3_:Object = _loc2_[param1];
         if(Boolean(_loc3_))
         {
            _loc4_ = new ActionData();
            _loc4_.m_id = _loc3_.id;
            _loc4_.m_rid = _loc3_.id;
            _loc4_.m_cName = _loc3_.cName;
            _loc4_.m_fNum = _loc3_.fNum;
            _loc4_.m_width = _loc3_.width;
            _loc4_.m_height = _loc3_.height;
            _loc4_.m_x = _loc3_.x;
            _loc4_.m_y = _loc3_.y;
            _loc4_.m_dIval = StringUtil.extractStringToIntArray(_loc3_.dIval);
            this.m_actList[param1] = _loc4_;
         }
         if(!_loc4_)
         {
            _loc4_ = this.getEmptyAction();
         }
         return _loc4_;
      }
   }
}

