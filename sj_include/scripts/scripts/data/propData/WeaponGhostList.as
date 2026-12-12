package data.propData
{
   import cfg.Global;
   import utils.FCopyObj;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class WeaponGhostList
   {
      
      private var m_map:HashMap;
      
      private var m_weaponInfoList:HashMap;
      
      public function WeaponGhostList()
      {
         super();
         this.m_map = new HashMap();
         this.m_weaponInfoList = new HashMap();
      }
      
      public function getProp(param1:int) : WeaponGhostData
      {
         var _loc2_:WeaponGhostData = null;
         if(this.m_map.getValue(param1) == null)
         {
            _loc2_ = this.getPropItemFromXML(param1);
            if(!Boolean(_loc2_))
            {
               return null;
            }
            this.addProp(param1,_loc2_);
         }
         return FCopyObj.clone(this.m_map.getValue(param1));
      }
      
      private function addProp(param1:int, param2:WeaponGhostData) : void
      {
         this.m_map.put(param1,param2);
      }
      
      private function getPropItemFromXML(param1:int) : WeaponGhostData
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhost");
         var _loc3_:Object = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:WeaponGhostData = new WeaponGhostData();
         _loc4_.id = _loc3_.ID;
         _loc4_.quality = _loc3_.Quality;
         _loc4_.name = _loc3_.name;
         _loc4_.describe = _loc3_.describe;
         _loc4_.describeBase = StringUtil.extractStringToNumberArray(_loc3_.describeBase);
         _loc4_.describeParam = StringUtil.extractStringToNumberArray(_loc3_.describeParam);
         _loc4_.actId = _loc3_.iconId;
         _loc4_.attr = int(_loc3_.Attr);
         _loc4_.effect = StringUtil.extractStringToIntArray(_loc3_.effectId);
         return _loc4_;
      }
      
      public function getInfo(param1:int) : WeaponInfo
      {
         var _loc2_:WeaponInfo = this.m_weaponInfoList.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = this.getWeaponInfoFromXML(param1);
            if(!Boolean(_loc2_))
            {
               return null;
            }
            this.addInfo(param1,_loc2_);
         }
         return _loc2_;
      }
      
      private function addInfo(param1:int, param2:WeaponInfo) : void
      {
         this.m_weaponInfoList.put(param1,param2);
      }
      
      private function getWeaponInfoFromXML(param1:int) : WeaponInfo
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponInfo");
         var _loc3_:Object = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:WeaponInfo = new WeaponInfo();
         _loc4_.id = param1;
         _loc4_.name = _loc3_.name;
         _loc4_.type = _loc3_.type;
         _loc4_.background = _loc3_.background;
         _loc4_.backgroundPos = StringUtil.extractStringToIntArray(_loc3_.bgPosition);
         _loc4_.holePosition = StringUtil.extractStringToArrayInArray(_loc3_.holePosition);
         _loc4_.lines = StringUtil.extractStringToArrayInArray(_loc3_.line);
         return _loc4_;
      }
   }
}

