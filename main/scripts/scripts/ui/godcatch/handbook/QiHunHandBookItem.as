package ui.godcatch.handbook
{
   import cfg.Global;
   import data.GameData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import ui.properties.TypeSetting;
   
   public class QiHunHandBookItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcQuality:MovieClip;
      
      private var m_item:DictItem;
      
      public function QiHunHandBookItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_item = new DictItem(m_content["fla_mcItem"] as MovieClip);
         m_mcQuality = m_content["fla_mcQuality"];
         m_mcQuality.gotoAndStop(1);
      }
      
      public function update(param1:WeaponGhostData, param2:int) : void
      {
         var _loc3_:WeaponGhostData = null;
         if(param1 != null)
         {
            _loc3_ = GameData.g_weaponGhostList.getProp(param1.id);
            if(_loc3_)
            {
               _loc3_.soulId = 0;
               _loc3_.level = 1;
               _loc3_.actId++;
               m_item.updateItemData(_loc3_);
               updateGridTip(_loc3_);
            }
            m_mcQuality.gotoAndStop(param1.quality);
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_item.grid.render(param1);
      }
      
      private function updateGridTip(param1:WeaponGhostData) : void
      {
         if(!param1 || !m_item || !m_item.grid || !m_item.grid.Icon)
         {
            return;
         }
         var _loc2_:String = TypeSetting.setWeaponGhostType(param1);
         var _loc3_:String = getWeaponGhostAccessMethod(param1.id);
         if(_loc3_ != "")
         {
            _loc2_ = _loc2_.replace("</body></html>","<p></p><p><font color=\'#ffff00\'>获取途径：</font>" + _loc3_ + "</p></body></html>");
         }
         m_item.grid.Icon.forceTip = _loc2_;
      }
      
      private function getWeaponGhostAccessMethod(param1:int) : String
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhost");
         var _loc3_:Object = _loc2_ ? _loc2_[param1] : null;
         return _loc3_ && _loc3_["accessMethod"] ? String(_loc3_["accessMethod"]) : "";
      }
   }
}

