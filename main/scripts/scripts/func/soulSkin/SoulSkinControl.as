package func.soulSkin
{
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import net.protocol.soul.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.mainUI.MainUIContorl;
   import ui.soul.SoulControl;
   
   public class SoulSkinControl
   {
      
      private static var g_instance:SoulSkinControl;
      
      public static const SOULSKIN_REFRESH_LIST:int = 1;
      
      public static const SOULSKIN_REFRESH_SOUL:int = 15;
      
      public static const SOULSKIN_REFRESH_ATTR:int = 16;
      
      public static const SOUL_WEAPON_LIST:int = 6;
      
      public static const SOUL_MASK_LIST:int = 7;
      
      public static const SOUL_FOOT_LIST:int = 2;
      
      public static const SOUL_SPECIALACT_LIST:int = 3;
      
      public static const SOUL_HALO_LIST:int = 5;
      
      public static const SOUL_WATER_LIST:int = 4;
      
      private var _soulID:int;
      
      private var _pageIndex:int = 1;
      
      private var _mallIndex:int = 1;
      
      private var _groupIndex:int = 0;
      
      private var _groupSelectIndex:int = 1;
      
      private var _defaultSkinData:SoulSkinData;
      
      public var selectSkinItem:int;
      
      private var m_panel:SoulSkinPanel;
      
      public var m_limitHaloList:Array;
      
      public function SoulSkinControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : SoulSkinControl
      {
         if(!g_instance)
         {
            g_instance = new SoulSkinControl();
         }
         return g_instance;
      }
      
      public function setDefaultSkinData(param1:SoulSkinData) : void
      {
         _defaultSkinData = param1;
      }
      
      public function getDefaultSkinData() : SoulSkinData
      {
         return _defaultSkinData;
      }
      
      public function setPageIndex(param1:int) : void
      {
         _pageIndex = param1;
      }
      
      public function setGroupIndex(param1:int) : void
      {
         _groupIndex = param1;
      }
      
      public function setGroupSelectIndex(param1:int) : void
      {
         _groupSelectIndex = param1;
      }
      
      public function getGroupSelectIndex() : int
      {
         return _groupSelectIndex;
      }
      
      public function getPageIndex() : int
      {
         return _pageIndex;
      }
      
      public function setMallIndex(param1:int) : void
      {
         _mallIndex = param1;
      }
      
      public function getMallIndex() : int
      {
         return _mallIndex;
      }
      
      public function getGroupIndex() : int
      {
         return _groupIndex;
      }
      
      public function checkGroupSoulSkin() : Boolean
      {
         return _pageIndex == 6;
      }
      
      private function initData() : void
      {
         m_panel = new SoulSkinPanel();
      }
      
      public function refreshData(param1:PropBaseData) : void
      {
         var _loc2_:SoulSlotData = null;
         if(m_panel && m_panel.isPopUp)
         {
            _loc2_ = SoulModel.getInstance().curShowSoul;
            if(_loc2_)
            {
               _loc2_.ball.soulSkinItem = param1.soulSkinItem;
               _loc2_.ball.soulSkinUid = param1.soulSkinUid;
               _loc2_.ball.soulSkinTime = param1.soulSkinTime;
               SoulAttrCalculater.getInstance().calcAttr(_loc2_.ball);
               SoulControl.getInstance().updateSoulAttr();
               MainUIContorl.getInstance().updateSoulSlot();
               ThousandTowerControl.getInstance().updateSoulList();
               m_panel.refresh();
            }
         }
      }
      
      public function fubaoToShop(param1:int) : void
      {
         m_panel.refresh(param1);
         if(!m_panel.isPopUp)
         {
            _pageIndex = param1;
            _groupIndex = 0;
            _groupSelectIndex = 1;
            SoulSkinModule.getInstance().getPackSoulList();
            m_panel.show();
         }
         Send.sendUpdateDiyBag(1);
         Send.sendUpdateDiyBag(2);
         Send.sendUpdateDiyBag(3);
      }
      
      public function openSkinPanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.refresh();
         }
         else
         {
            _pageIndex = 1;
            _groupIndex = 0;
            _groupSelectIndex = 1;
            SoulSkinModule.getInstance().getPackSoulList();
            m_panel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
         Send.sendUpdateDiyBag(1);
         Send.sendUpdateDiyBag(2);
         Send.sendUpdateDiyBag(3);
         Send.sendUpdateDiyBag(4);
      }
      
      public function closeSkinPanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
         selectSkinItem = 0;
      }
      
      public function changePage(param1:int, param2:int) : void
      {
      }
      
      public function get soulID() : int
      {
         return this._soulID;
      }
      
      public function previewSoulSkin(param1:SoulSkinData) : void
      {
         selectSkinItem = param1.propId;
         this.m_panel.previewSoulSkin(param1);
      }
      
      public function changeGroupSkin(param1:int) : void
      {
         this._groupIndex = param1;
         m_panel.refresh();
      }
      
      public function changeSlot(param1:int) : void
      {
         if(_soulID == param1)
         {
            return;
         }
         this._soulID = param1;
         SoulModel.getInstance().curShowSoul = SoulModel.getInstance().getSoul(param1);
         m_panel.refresh();
      }
      
      public function changeMallIndex(param1:int) : void
      {
         this._mallIndex = param1;
         m_panel.refresh();
      }
      
      public function previewDIY() : void
      {
         var _loc2_:SoulSkinData = null;
         var _loc3_:Array = null;
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         _loc2_ = SoulSkinModule.getInstance().getSoulSkinByItem(_loc1_.ball.soulSkinItem);
         if(!_loc2_)
         {
            _loc3_ = SoulSkinModule.getInstance().soulSkinList(_loc1_);
            _loc2_ = _loc3_[0];
         }
         this.m_panel.previewSoulSkin(_loc2_);
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         this.m_panel.previewSoulHalo(param1);
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         this.m_panel.previewSoulWater(param1,param2);
      }
   }
}

