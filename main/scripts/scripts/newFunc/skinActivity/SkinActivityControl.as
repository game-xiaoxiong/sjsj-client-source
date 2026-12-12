package newFunc.skinActivity
{
   import cfg.Global;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import func.soulSkin.SoulSkinModule;
   import soundPlayer.BackGroundSound;
   
   public class SkinActivityControl
   {
      
      private static var m_instance:SkinActivityControl;
      
      private var m_panel:SkinActivityPanel;
      
      private var m_all:Vector.<SkinActivityData>;
      
      public function SkinActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
      }
      
      public static function getInstance() : SkinActivityControl
      {
         if(!m_instance)
         {
            m_instance = new SkinActivityControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SkinActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         BackGroundSound.getInstance().playMusic(GameData.g_musicList[3]);
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function onShow(param1:SkinActivityData) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.onShow(param1);
         }
      }
      
      public function onShow2(param1:SkinActivityData) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.onShow2(param1);
         }
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = null;
         var _loc1_:SkinActivityData = null;
         this.m_all = new Vector.<SkinActivityData>();
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propSkinActivity");
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = new SkinActivityData(_loc2_);
               this.m_all.push(_loc1_);
            }
         }
      }
      
      public function getCFGByType(param1:int) : Array
      {
         var _loc3_:SkinActivityData = null;
         if(!m_all)
         {
            initCFG();
         }
         var _loc2_:Array = [];
         for each(_loc3_ in m_all)
         {
            if(_loc3_.type == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getCFGById(param1:int) : SkinActivityData
      {
         var _loc2_:SkinActivityData = null;
         if(!m_all)
         {
            initCFG();
         }
         for each(_loc2_ in m_all)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getCFGByLength() : int
      {
         if(!m_all)
         {
            initCFG();
         }
         return m_all.length;
      }
      
      public function getCFGActivityPrice() : int
      {
         var _loc1_:* = null;
         if(!m_all)
         {
            initCFG();
         }
         return _loc1_.mallIdActivity;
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
   }
}

