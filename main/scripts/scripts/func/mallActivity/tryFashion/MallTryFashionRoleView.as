package func.mallActivity.tryFashion
{
   import cfg.constCFG;
   import control.mall.MallData;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import render.role.PlayerFashion;
   import uiComponent.grid.F_absGrid;
   
   public class MallTryFashionRoleView
   {
      
      public static const ROLE_VIEW_HAIR:int = 0;
      
      public static const ROLE_VIEW_FACE:int = 1;
      
      public static const ROLE_VIEW_BODY:int = 2;
      
      public static const ROLE_VIEW_TROUSERS:int = 3;
      
      public static const ROLE_VIEW_WINDS:int = 4;
      
      public static const ROLE_VIEW_HANDHOLD:int = 5;
      
      public static const ROLE_VIEW_SHOE:int = 6;
      
      public static const ROLE_VIEW_BACKGROUND:int = 7;
      
      public static const TYPE_MALL:int = 0;
      
      public static const TYPE_NORMAL:int = 1;
      
      protected var m_content:MovieClip;
      
      private var m_playerHolder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_playerData:PlayerData;
      
      private var m_fashionItems:Vector.<F_absGrid>;
      
      private var m_curShowItemArray:Array = [];
      
      private var m_type:int;
      
      private var m_strSign:String = "mall";
      
      public function MallTryFashionRoleView(param1:MovieClip, param2:String = "mall", param3:int = 0)
      {
         super();
         m_content = param1;
         m_type = param3;
         m_strSign = param2;
         initPanel();
      }
      
      public function get playerData() : PlayerData
      {
         return m_playerData;
      }
      
      public function get playerFashion() : PlayerFashion
      {
         return m_playerFashion;
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGrid = null;
         m_playerHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         m_playerHolder.addChild(m_playerFashion);
         m_playerData = new PlayerData();
         m_playerData.sex = GameData.me.sex;
         m_fashionItems = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 9)
         {
            _loc2_ = new F_absGrid(_loc1_ - 1,m_content["fla_mcEquipmentSlot" + _loc1_] as MovieClip);
            _loc2_.addEventListener("click",onClickHander);
            m_fashionItems.push(_loc2_);
            _loc1_++;
         }
         updatePanel();
      }
      
      private function onClickHander(param1:MouseEvent) : void
      {
         var _loc2_:int = int((param1.target as F_absGrid).gridID);
         switch(this.m_type)
         {
            case 0:
               MallTryFashionControl.getInstance().suit = null;
               MallTryFashionControl.getInstance().clearTryFashionDataByIndex(_loc2_,m_strSign);
               break;
            case 1:
               this.removeItem(_loc2_);
         }
      }
      
      public function updatePanel() : void
      {
         switch(this.m_type)
         {
            case 0:
               this.updatePanelByMall();
               break;
            case 1:
               this.updateView();
         }
      }
      
      public function addItem(param1:int) : void
      {
         var _loc2_:int = 0;
         if(this.m_type == 0)
         {
            return;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.ItemKind1 == 1)
         {
            _loc2_ = int(constCFG.getIndexBySuitId(_loc3_.ItemKind2));
            this.m_curShowItemArray[_loc2_] = _loc3_.itemId;
         }
         this.updateView();
      }
      
      public function removeItem(param1:int) : void
      {
         this.m_curShowItemArray[param1] = 0;
         this.updateView();
      }
      
      public function clearItem() : void
      {
         this.m_curShowItemArray = [];
         this.updateView();
      }
      
      private function updatePanelByMall() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MallData = null;
         m_curShowItemArray = [];
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = MallTryFashionControl.getInstance().getTryFashionDataByIndex(_loc2_);
            if(!_loc1_)
            {
               m_curShowItemArray[_loc2_] = 0;
            }
            else
            {
               m_curShowItemArray[_loc2_] = _loc1_.prop.itemId;
            }
            _loc2_++;
         }
         this.updateView();
      }
      
      private function updateView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:PropBaseData = null;
         var _loc4_:int = 0;
         _loc3_ = 0;
         for(; _loc3_ < 8; _loc3_++)
         {
            _loc1_ = int(m_curShowItemArray[_loc3_]);
            if(_loc1_ != 0)
            {
               _loc5_ = GameData.g_propList.getProp(_loc1_);
            }
            else
            {
               _loc5_ = null;
            }
            if(!_loc5_)
            {
               switch(_loc3_)
               {
                  case 0:
                     m_playerData.suitHeadId = GameData.me.suitHeadId;
                     _loc4_ = int(GameData.me.suitHeadId);
                     break;
                  case 1:
                     m_playerData.suiteFace = GameData.me.suiteFace;
                     _loc4_ = int(GameData.me.suiteFace);
                     break;
                  case 2:
                     m_playerData.suitSoulId = GameData.me.suitSoulId;
                     _loc4_ = int(GameData.me.suitSoulId);
                     break;
                  case 3:
                     m_playerData.suiteTrousers = GameData.me.suiteTrousers;
                     _loc4_ = int(GameData.me.suiteTrousers);
                     break;
                  case 4:
                     m_playerData.suitBackId = GameData.me.suitBackId;
                     _loc4_ = int(GameData.me.suitBackId);
                     break;
                  case 5:
                     m_playerData.suitWeaponId = GameData.me.suitWeaponId;
                     _loc4_ = int(GameData.me.suitWeaponId);
                     break;
                  case 6:
                     m_playerData.suiteShoes = GameData.me.suiteShoes;
                     _loc4_ = int(GameData.me.suiteShoes);
                     break;
                  case 7:
                     m_playerData.suiteBackground = GameData.me.suiteBackground;
                     _loc4_ = int(GameData.me.suiteBackground);
               }
               _loc2_ = GameData.g_propList.getProp(_loc4_);
               (m_fashionItems[_loc3_] as F_absGrid).addOrUpdateIcon(_loc2_);
               (m_fashionItems[_loc3_] as F_absGrid).enabled = false;
               continue;
            }
            (m_fashionItems[_loc3_] as F_absGrid).addOrUpdateIcon(_loc5_);
            (m_fashionItems[_loc3_] as F_absGrid).enabled = true;
            switch(_loc3_)
            {
               case 0:
                  m_playerData.suitHeadId = _loc5_.itemId;
                  break;
               case 1:
                  m_playerData.suiteFace = _loc5_.itemId;
                  break;
               case 2:
                  m_playerData.suitSoulId = _loc5_.itemId;
                  break;
               case 3:
                  m_playerData.suiteTrousers = _loc5_.itemId;
                  break;
               case 4:
                  m_playerData.suitBackId = _loc5_.itemId;
                  break;
               case 5:
                  m_playerData.suitWeaponId = _loc5_.itemId;
                  break;
               case 6:
                  m_playerData.suiteShoes = _loc5_.itemId;
                  break;
               case 7:
                  m_playerData.suiteBackground = _loc5_.itemId;
            }
         }
         m_playerFashion.reset(m_playerData);
      }
   }
}

