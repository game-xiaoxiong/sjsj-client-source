package func.fashionRoom
{
   import cfg.constCFG;
   import control.data.DataPropControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import net.protocol.goods.Send;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   
   public final class FashionDataControl extends DataPropControl
   {
      
      private static var g_instance:FashionDataControl;
      
      private static const ID_MAP:Array = [7,20,8,21,10,9,22,23];
      
      private var m_equipedArr:Array;
      
      private var m_backUpArr:Array;
      
      private var m_hasBackUp:Boolean;
      
      public function FashionDataControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         init();
      }
      
      public static function getInstance() : FashionDataControl
      {
         if(!g_instance)
         {
            g_instance = new FashionDataControl();
         }
         return g_instance;
      }
      
      override protected function init() : void
      {
         super.init();
         m_maxItemNum = 36;
         m_curItemNum = 0;
         m_equipedArr = [];
      }
      
      public function initEquipArr() : void
      {
         if(GameData.me)
         {
            this.m_hasBackUp = false;
            this.m_backUpArr = [];
            m_equipedArr[0] = GameData.me.suitHeadId;
            m_equipedArr[1] = GameData.me.suiteFace;
            m_equipedArr[2] = GameData.me.suitSoulId;
            m_equipedArr[3] = GameData.me.suiteTrousers;
            m_equipedArr[4] = GameData.me.suitBackId;
            m_equipedArr[5] = GameData.me.suitWeaponId;
            m_equipedArr[6] = GameData.me.suiteShoes;
            m_equipedArr[7] = GameData.me.suiteBackground;
         }
      }
      
      public function checkNightSuit() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 300436;
         while(_loc1_ <= 300448)
         {
            if(checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkGhostSuit() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 300449;
         while(_loc1_ <= 300454)
         {
            if(checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkGhostOrNightSuit() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 300436;
         while(_loc1_ <= 300454)
         {
            if(checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkSuitUpById(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         var _loc4_:int = int(_loc3_.ItemKind2);
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc4_ == constCFG.Suit_Id_Map[_loc2_])
            {
               break;
            }
            _loc2_++;
         }
         switch(_loc2_)
         {
            case 0:
               _loc5_ = int(GameData.me.suitHeadId);
               break;
            case 1:
               _loc5_ = int(GameData.me.suiteFace);
               break;
            case 2:
               _loc5_ = int(GameData.me.suitSoulId);
               break;
            case 3:
               _loc5_ = int(GameData.me.suiteTrousers);
               break;
            case 4:
               _loc5_ = int(GameData.me.suitBackId);
               break;
            case 5:
               _loc5_ = int(GameData.me.suitWeaponId);
               break;
            case 6:
               _loc5_ = int(GameData.me.suiteShoes);
               break;
            case 7:
               _loc5_ = int(GameData.me.suiteBackground);
         }
         if(_loc5_ == _loc3_.itemId)
         {
            return true;
         }
         return false;
      }
      
      private function changeStationFromFashionBagToFashionBag(param1:int, param2:int) : void
      {
         var _loc3_:PropBaseData = getProp(param1);
         if(!_loc3_)
         {
            return;
         }
         Send.changeProp(5,param1,param2);
      }
      
      private function changeStationFromFashionBagToEquipment(param1:int, param2:int) : void
      {
         var _loc3_:PropBaseData = getProp(param1);
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.type != 1)
         {
            PromptControl.getInstance().autoDestroyText("该物品不可装备");
         }
         else if(_loc3_ && ((_loc3_ as PropFitData).needSex == 2 || (_loc3_ as PropFitData).needSex == GameData.me.sex))
         {
            Send.useFit(param1,param2,5);
            trace("装备时装：",param1,param2);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("该物品不可装备");
         }
      }
      
      public function changeStation(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(param1 == param2 && param3 == param4)
         {
            return;
         }
         if(param1 == 5)
         {
            if(param2 == 5)
            {
               changeStationFromFashionBagToFashionBag(param3,param4);
            }
            else if(param2 == 2)
            {
               changeStationFromFashionBagToEquipment(param3,param4);
            }
         }
      }
      
      public function tidyBag() : void
      {
         Send.sendSortPackage(5);
      }
      
      public function set hasBackUp(param1:Boolean) : void
      {
         m_hasBackUp = param1;
      }
      
      public function backUpEquip() : void
      {
         var _loc1_:int = 0;
         if(this.m_hasBackUp)
         {
            return;
         }
         this.m_hasBackUp = true;
         this.m_backUpArr = [];
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            this.m_backUpArr[_loc1_] = this.m_equipedArr[_loc1_];
            _loc1_++;
         }
      }
      
      public function changeEquipedProp(param1:PropBaseData, param2:Boolean = true) : void
      {
         var _loc3_:int = 0;
         this.backUpEquip();
         _loc3_ = 0;
         while(_loc3_ < ID_MAP.length)
         {
            if(param1.ItemKind2 == ID_MAP[_loc3_])
            {
               if(param2)
               {
                  if(this.m_equipedArr[_loc3_] != param1.itemId)
                  {
                     this.m_equipedArr[_loc3_] = param1.itemId;
                     FashionRoomControl.getInstance().refreshFashionShow();
                     return;
                  }
               }
               else if(this.m_equipedArr[_loc3_] == param1.itemId)
               {
                  this.m_equipedArr[_loc3_] = 0;
                  FashionRoomControl.getInstance().refreshFashionShow();
                  return;
               }
            }
            _loc3_++;
         }
      }
      
      private function useFitProp(param1:PropFitData) : void
      {
         Send.useFit(param1.index,param1.ItemKind2,5);
      }
      
      public function useProp(param1:PropBaseData) : void
      {
         if(param1.ItemKind1 != 1)
         {
            return;
         }
         switch(int(param1.ItemKind2) - 7)
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 13:
            case 14:
            case 15:
            case 16:
               changeStation(5,2,param1.index,param1.ItemKind2);
               break;
            case 4:
               Send.useFit(param1.index,11,5);
               break;
            case 7:
            case 8:
               useFitProp(param1 as PropFitData);
               break;
            case 9:
               SoulControl.getInstance().equipSoulBall(param1);
         }
      }
      
      public function checkIsEquiped(param1:PropBaseData) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < ID_MAP.length)
         {
            if(param1.ItemKind2 == ID_MAP[_loc3_])
            {
               _loc2_ = _loc3_;
            }
            _loc3_++;
         }
         if(this.m_equipedArr[_loc2_] && this.m_equipedArr[_loc2_] == param1.itemId)
         {
            return true;
         }
         return false;
      }
      
      public function getEquipedItem(param1:int) : int
      {
         return this.m_equipedArr[param1];
      }
      
      public function getBackUpItem(param1:int) : int
      {
         return this.m_backUpArr[param1];
      }
      
      public function getPropByItemId(param1:int) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         for each(var _loc3_:String in m_dic)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc3_);
            if(_loc2_ && _loc2_.itemId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getBackUpType(param1:int) : int
      {
         if(m_equipedArr[param1] == m_backUpArr[param1])
         {
            return 0;
         }
         if(m_equipedArr[param1] > 0)
         {
            return 1;
         }
         if(m_backUpArr[param1] > 0)
         {
            return 2;
         }
         return 0;
      }
      
      public function checkHasItem(param1:int) : Boolean
      {
         var _loc2_:PropBaseData = null;
         for each(var _loc3_:String in m_dic)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc3_);
            if(_loc2_ && _loc2_.itemId == param1)
            {
               return true;
            }
         }
         if(param1 == GameData.me.suitHeadId || param1 == GameData.me.suiteFace || param1 == GameData.me.suitSoulId || param1 == GameData.me.suiteTrousers || param1 == GameData.me.suitBackId || param1 == GameData.me.suitWeaponId || param1 == GameData.me.suiteShoes || param1 == GameData.me.suiteBackground)
         {
            return true;
         }
         return false;
      }
      
      override public function getExtraStationWithItem(param1:int, param2:int) : int
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.ItemKind1 == 1 && _loc3_.ItemKind2 != 16)
         {
            return super.getExtraStationWithItem(param1,param2);
         }
         return 0;
      }
      
      public function checkSwimmingSuit() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 300565;
         while(_loc1_ <= 300578)
         {
            if(checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         _loc1_ = 300405;
         while(_loc1_ <= 300418)
         {
            if(checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
   }
}

