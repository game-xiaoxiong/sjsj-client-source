package func.soulSkin
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class SoulSkinModule
   {
      
      private static var g_instance:SoulSkinModule;
      
      public static const DEFAULT_SKIN_ITEM_ID:int = 1000001;
      
      public static var LeftFootResId:int;
      
      public static var RightFootResId:int;
      
      public static var footPointX:int;
      
      public static var actId:int;
      
      public static var soulSpecialAct:int;
      
      private var _soulSkinList:Array = [];
      
      private var _skinItemList:Array = [];
      
      private var _groupSkinList:Array = [];
      
      private var _skinList:Array = [];
      
      private var m_groupPage:int = 1;
      
      private var _packSoulList:Array = [];
      
      private var _soulFootList:Array;
      
      private var m_footList:Array = [];
      
      private var m_soulHaloList:Array;
      
      private var m_haloList:Array;
      
      private var m_waterCFGList:Array;
      
      private var m_waterList:Array;
      
      private var m_specialAct:Array;
      
      private var m_specialArr:Array = [];
      
      private var m_specialActList:Array = [];
      
      public var mallSpecialAct:int;
      
      public var mallAct:int;
      
      private var mallActList:Array = [];
      
      public function SoulSkinModule()
      {
         super();
      }
      
      public static function getInstance() : SoulSkinModule
      {
         if(g_instance == null)
         {
            g_instance = new SoulSkinModule();
         }
         return g_instance;
      }
      
      public function initSoulSkinList(param1:int = 0) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc6_:SoulSkinData = null;
         var _loc4_:SoulSkinData = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         for each(_loc2_ in GameData.g_soulList)
         {
            this._soulSkinList[_loc2_.itemId] = [];
            _loc6_ = new SoulSkinData();
            _loc6_.setData(_loc2_.itemId,1000001,0,0,0,1);
            this._soulSkinList[_loc2_.itemId].push(_loc6_);
            if(_loc2_.skinList && _loc2_.skinList.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc2_.skinList.length)
               {
                  _loc3_ = _loc2_.skinList[_loc5_];
                  if(_loc3_[0] > 0)
                  {
                     _loc4_ = new SoulSkinData();
                     _loc4_.setData(_loc2_.itemId,_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
                     if(_loc3_[2] > 0)
                     {
                        this._soulSkinList[_loc2_.itemId].push(_loc4_);
                     }
                     this._skinItemList.push(_loc4_);
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      public function checkHasSkinItem(param1:int) : Boolean
      {
         var _loc2_:SoulSkinData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._skinList.length)
         {
            _loc2_ = this._skinList[_loc3_];
            if(_loc2_ && param1 == _loc2_.propId)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function soulSkinList(param1:SoulSlotData) : Array
      {
         var _loc4_:SoulSkinData = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:int = 0;
         if(param1.ball.soulSkinItem > 0)
         {
            _loc4_ = new SoulSkinData();
            _loc8_ = int(getSoulSkinByItem(param1.ball.soulSkinItem).suitId);
            _loc6_ = int(getSoulSkinByItem(param1.ball.soulSkinItem).tage);
            _loc4_.setData(param1.itemId,param1.ball.soulSkinItem,_loc8_,param1.ball.soulSkinTime,_loc6_);
            _loc4_.uid = param1.ball.soulSkinUid;
            _loc2_.push(_loc4_);
         }
         _loc5_ = 0;
         while(_loc5_ < this._skinList.length)
         {
            _loc4_ = this._skinList[_loc5_];
            if(param1.itemId == _loc4_.soulId)
            {
               _loc2_.push(_loc4_);
            }
            _loc5_++;
         }
         var _loc3_:Array = this._soulSkinList[param1.itemId];
         if(_loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc7_];
               if(_loc4_.time == 0 && _loc4_.propId != param1.ball.soulSkinItem)
               {
                  if(!checkHasSkinItem(_loc4_.propId))
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               _loc7_++;
            }
         }
         return _loc2_.sort(sortList);
      }
      
      private function sortList(param1:SoulSkinData, param2:SoulSkinData) : int
      {
         if(param1.suitId == param2.suitId)
         {
            return param1.propId - param2.propId;
         }
         return param1.suitId - param2.suitId;
      }
      
      public function initGroupSkinList(param1:int, param2:int, param3:Array) : void
      {
         var _loc4_:SoulSkinData = null;
         var _loc5_:int = 0;
         if(this._groupSkinList[param2] == null)
         {
            this._groupSkinList[param2] = [];
         }
         if(this._groupSkinList[0] == null)
         {
            this._groupSkinList[0] = [];
         }
         if(param3 && param3.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < param3.length)
            {
               if(param3[_loc5_][0] > 0)
               {
                  _loc4_ = new SoulSkinData();
                  _loc4_.setData(param1,param3[_loc5_][0],param3[_loc5_][1],param3[_loc5_][2],param3[_loc5_][3]);
                  GameData.g_skinItemList.push(_loc4_);
                  if(param3[_loc5_][2] == 0)
                  {
                     this._groupSkinList[0].push(_loc4_);
                     this._groupSkinList[param2].push(_loc4_);
                  }
               }
               _loc5_++;
            }
         }
      }
      
      public function skinList(param1:int) : Array
      {
         if(this._groupSkinList[param1] == null)
         {
            return [];
         }
         return this._groupSkinList[param1];
      }
      
      public function setGroupPage(param1:int) : void
      {
         m_groupPage = param1;
      }
      
      public function getGroupPage() : int
      {
         return m_groupPage;
      }
      
      public function getSelectSkinSoul() : SoulSkinData
      {
         var _loc1_:int = 0;
         var _loc2_:int = SoulSkinControl.getInstance().getGroupIndex();
         while(_loc1_ < this._groupSkinList[_loc2_].length)
         {
            if(_loc1_ == (m_groupPage - 1) * 6)
            {
               return this._groupSkinList[_loc2_][_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
      
      public function getSoulSkinByItem(param1:int) : SoulSkinData
      {
         var _loc2_:SoulSkinData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._skinItemList.length)
         {
            _loc2_ = this._skinItemList[_loc3_];
            if(_loc2_.propId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function receiveSoulSkinData(param1:int, param2:String, param3:int, param4:int) : void
      {
         var _loc5_:SoulSkinData = null;
         var _loc7_:SoulSkinData = null;
         var _loc6_:int = 0;
         loop1:
         switch(param1 - 1)
         {
            case 0:
               _loc7_ = getSoulSkinByItem(param3);
               if(_loc7_)
               {
                  _loc5_ = new SoulSkinData();
                  _loc5_.setData(_loc7_.soulId,param3,_loc7_.suitId,param4,_loc7_.tage);
                  _loc5_.uid = param2;
                  this._skinList.push(_loc5_);
               }
               break;
            case 1:
               _loc6_ = 0;
               while(true)
               {
                  if(_loc6_ >= this._skinList.length)
                  {
                     break loop1;
                  }
                  _loc5_ = this._skinList[_loc6_];
                  if(param2 == _loc5_.uid)
                  {
                     break;
                  }
                  _loc6_++;
               }
               this._skinList.splice(_loc6_,1);
         }
      }
      
      public function receiveSoulSkin(param1:SoulSlotData, param2:String) : void
      {
      }
      
      public function checkSoulIsWear(param1:SoulSkinData) : Boolean
      {
         var _loc2_:PropBaseData = null;
         if(param1.propId == 1000001)
         {
            return SoulModel.getInstance().curShowSoul.ball.soulSkinItem == 0;
         }
         _loc2_ = SoulModel.getInstance().curShowSoul.ball;
         return SoulModel.getInstance().curShowSoul.ball.soulSkinUid == param1.uid;
      }
      
      public function checkSkinWear(param1:int) : Boolean
      {
         var _loc3_:SoulSlotData = null;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         _loc4_ = 1;
         while(_loc4_ < 5)
         {
            _loc3_ = SoulModel.getInstance().getSoul(_loc4_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.ball.soulSkinItem == param1;
            }
            if(_loc2_)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return checkPackSoulWearSkin(param1);
      }
      
      public function checkPackSoulWearSkin(param1:int) : Boolean
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._packSoulList.length)
         {
            _loc2_ = this._packSoulList[_loc3_];
            if(_loc2_.soulSkinItem > 0 && _loc2_.soulSkinItem == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getPackSoulList() : void
      {
         var _loc2_:PropBaseData = null;
         _packSoulList = [];
         var _loc3_:Dictionary = DataBackpackControl.getInstance().dic;
         for each(var _loc1_:String in _loc3_)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(_loc2_)
            {
               if(_loc2_.ItemKind1 == 1 && _loc2_.ItemKind2 == 16)
               {
                  this._packSoulList.push(_loc2_);
               }
            }
         }
      }
      
      public function soulWeaponList(param1:SoulSlotData) : Array
      {
         return undefined;
      }
      
      public function initWaterCFGList() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDiyWater");
         m_waterCFGList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               m_waterCFGList.push(_loc2_);
            }
         }
      }
      
      public function initSoulHaloList() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDiyHalo");
         m_soulHaloList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               m_soulHaloList.push(_loc2_);
            }
         }
      }
      
      public function initSoulFootList() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDiyFoot");
         _soulFootList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _soulFootList.push(_loc2_);
            }
         }
      }
      
      public function getFootIdDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!_soulFootList)
         {
            initSoulFootList();
         }
         for each(var _loc2_:Object in _soulFootList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getFootItemIdDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!_soulFootList)
         {
            initSoulFootList();
         }
         for each(var _loc2_:Object in _soulFootList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ItemId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function soulFootList(param1:SoulSlotData) : Array
      {
         var _loc4_:Array = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         if(param1.ball.footId > 0)
         {
            _loc2_.push([getFootItemIdDataById(param1.ball.footId),"",1,0,1]);
         }
         if(m_footList)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_footList.length)
            {
               _loc4_ = this.m_footList[_loc3_];
               if(_loc4_)
               {
                  _loc2_.push(_loc4_);
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function soulHaloList(param1:SoulSlotData) : Array
      {
         if(!this.m_soulHaloList)
         {
            this.initSoulHaloList();
         }
         this.m_soulHaloList.sort(sortHaloList);
         return this.m_soulHaloList;
      }
      
      private function sortHaloList(param1:Object, param2:Object) : int
      {
         var _loc3_:SoulSlotData = null;
         var _loc4_:int = int(param1["ItemId"]);
         var _loc6_:int = int(param2["ItemId"]);
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         _loc3_ = SoulModel.getInstance().getSoul(SoulSkinControl.getInstance().soulID);
         if(this.checkHasHalo(_loc4_))
         {
            _loc7_ = 1;
         }
         else if(_loc3_.ball.haloId == _loc4_)
         {
            _loc7_ = 2;
         }
         if(this.checkHasHalo(_loc6_))
         {
            _loc5_ = 1;
         }
         else if(_loc3_.ball.haloId == _loc6_)
         {
            _loc5_ = 2;
         }
         if(_loc7_ != _loc5_)
         {
            return _loc5_ - _loc7_;
         }
         return _loc4_ - _loc6_;
      }
      
      public function getWaterCfgList() : Array
      {
         if(!this.m_waterCFGList)
         {
            this.initWaterCFGList();
         }
         return this.m_waterCFGList;
      }
      
      public function haloMallList() : Array
      {
         var _loc1_:MallData = null;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         if(this.m_soulHaloList == null)
         {
            this.initSoulHaloList();
         }
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         _loc2_ = 0;
         while(_loc2_ < m_soulHaloList.length)
         {
            if(int(m_soulHaloList[_loc2_]["isDisplay"]) > 0)
            {
               _loc1_ = MallDataControl.getInstance().getMallDataById(int(m_soulHaloList[_loc2_]["ItemId"]));
               if(_loc1_.startTime == 0 && _loc1_.endTime == 0 || _loc4_ >= _loc1_.startTime && _loc4_ < _loc1_.endTime)
               {
                  _loc3_.push(m_soulHaloList[_loc2_]);
               }
            }
            _loc2_++;
         }
         _loc3_.sort(compareHalo);
         return _loc3_;
      }
      
      private function compareHalo(param1:Object, param2:Object) : int
      {
         return int(param2["Sort"]) - int(param1["Sort"]);
      }
      
      public function waterMallList() : Array
      {
         var _loc1_:MallData = null;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         if(this.m_waterCFGList == null)
         {
            this.initWaterCFGList();
         }
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         _loc2_ = 0;
         while(_loc2_ < m_waterCFGList.length)
         {
            if(int(m_waterCFGList[_loc2_]["CanBuy"]) > 0)
            {
               _loc1_ = MallDataControl.getInstance().getMallDataById(int(m_waterCFGList[_loc2_]["ItemId"]));
               if(_loc1_.startTime == 0 && _loc1_.endTime == 0 || _loc4_ >= _loc1_.startTime && _loc4_ < _loc1_.endTime)
               {
                  _loc3_.push(m_waterCFGList[_loc2_]);
               }
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function footList() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         if(this._soulFootList == null)
         {
            return [];
         }
         _loc1_ = 0;
         while(_loc1_ < _soulFootList.length)
         {
            if(int(_soulFootList[_loc1_]["isDisplay"]) > 0)
            {
               _loc2_.push([_soulFootList[_loc1_],1,0,0,0]);
            }
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function receiveSoulDiyData(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Array = null;
         _loc4_ = 0;
         var _loc3_:Object = null;
         _loc6_ = null;
         switch(param1 + 1)
         {
            case 2:
               m_footList = [];
               _loc4_ = 0;
               while(_loc4_ < param2.length)
               {
                  _loc5_ = getFootItemIdDataById(param2[_loc4_][1]);
                  if(_loc5_)
                  {
                     _loc6_ = [];
                     _loc6_.push(_loc5_,param2[_loc4_][0],param2[_loc4_][2],param2[_loc4_][3],0);
                     this.m_footList.push(_loc6_);
                  }
                  _loc4_++;
               }
               break;
            case 3:
               m_specialActList = [];
               _loc4_ = 0;
               while(_loc4_ < param2.length)
               {
                  _loc3_ = getSpecialActItemIdDataById(param2[_loc4_][1]);
                  if(_loc3_)
                  {
                     _loc6_ = [];
                     _loc6_.push(_loc3_,param2[_loc4_][0],param2[_loc4_][2],param2[_loc4_][3],0);
                     this.m_specialActList.push(_loc6_);
                  }
                  _loc4_++;
               }
               break;
            case 4:
               m_haloList = param2;
               break;
            case 5:
               this.m_waterList = param2;
         }
      }
      
      public function checkHasHalo(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_haloList.length)
         {
            if(param1 == this.m_haloList[_loc2_][1])
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function checkHasWater(param1:int) : Array
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_waterList.length)
         {
            if(param1 == this.m_waterList[_loc2_][1])
            {
               return this.m_waterList[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function checkWaterTime(param1:String) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_waterList.length)
         {
            if(param1 == this.m_waterList[_loc2_][0])
            {
               return this.m_waterList[_loc2_][3];
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function checkHasDiyItem(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc4_ = 0;
         if(SoulSkinControl.getInstance().checkGroupSoulSkin())
         {
            _loc3_ = SoulSkinControl.getInstance().getMallIndex();
         }
         else
         {
            _loc3_ = SoulSkinControl.getInstance().getPageIndex();
         }
         loop2:
         switch(_loc3_ - 2)
         {
            case 0:
               _loc4_ = 0;
               while(true)
               {
                  if(_loc4_ >= this.m_footList.length)
                  {
                     break loop2;
                  }
                  _loc2_ = this.m_footList[_loc4_];
                  if(_loc2_ && param1 == int(_loc2_[0]["ItemId"]))
                  {
                     break;
                  }
                  _loc4_++;
               }
               return true;
            case 1:
               _loc4_ = 0;
               while(_loc4_ < this.m_specialActList.length)
               {
                  _loc2_ = this.m_specialActList[_loc4_];
                  if(_loc2_ && param1 == int(_loc2_[0]["ItemId"]))
                  {
                     return true;
                  }
                  _loc4_++;
               }
               break;
            case 4:
            case 5:
         }
         return false;
      }
      
      public function initSoulSpecialActList() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDiyAction");
         m_specialAct = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               m_specialAct.push(_loc2_);
            }
         }
      }
      
      public function getSpecialActIdDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!m_specialAct)
         {
            initSoulSpecialActList();
         }
         for each(var _loc2_:Object in m_specialAct)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getSpecialActItemIdDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!m_specialAct)
         {
            initSoulSpecialActList();
         }
         for each(var _loc2_:Object in m_specialAct)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ItemId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getHaloItemIdDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!this.m_soulHaloList)
         {
            this.initSoulHaloList();
         }
         for each(var _loc2_:Object in m_soulHaloList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ItemId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function soulSpecialActList(param1:SoulSlotData) : Array
      {
         var _loc4_:Array = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         if(param1.ball.SpecialAct > 0)
         {
            _loc2_.push([getSpecialActItemIdDataById(param1.ball.SpecialAct),"",1,param1.ball.SpecialActTime,1]);
         }
         if(param1.ball.SpecialAct2 > 0)
         {
            _loc2_.push([getSpecialActItemIdDataById(param1.ball.SpecialAct2),"",1,0,1]);
         }
         if(m_specialActList)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_specialActList.length)
            {
               _loc4_ = this.m_specialActList[_loc3_];
               if(_loc4_)
               {
                  if(_loc4_[0]["SoulId"] == param1.ball.id)
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               _loc3_++;
            }
         }
         if(m_specialActList)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_specialActList.length)
            {
               _loc4_ = this.m_specialActList[_loc3_];
               if(_loc4_)
               {
                  if(_loc4_[0]["SoulId"] != param1.ball.id)
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function getSpecialActList(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotXmlData = null;
         mallActList[param1] = [];
         m_specialArr[param1] = [];
         this.m_specialArr[0] = [];
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_specialAct.length)
         {
            if(int(m_specialAct[_loc2_]["isDisplay"]))
            {
               _loc3_ = GameData.g_soulKeyBox.getValue(m_specialAct[_loc2_]["SoulId"]);
               m_specialArr[0].push([m_specialAct[_loc2_],1,0,0,0]);
               if(int(m_specialAct[_loc2_]["Sort"]) > _loc4_)
               {
                  _loc4_ = int(m_specialAct[_loc2_]["Sort"]);
                  mallActList[0] = [m_specialAct[_loc2_]["SoulId"],m_specialAct[_loc2_]["ActId"]];
               }
               if(_loc3_.country == param1)
               {
                  _loc4_ = 0;
                  m_specialArr[param1].push([m_specialAct[_loc2_],1,0,0,0]);
                  if(int(m_specialAct[_loc2_]["Sort"]) > _loc4_)
                  {
                     _loc4_ = int(m_specialAct[_loc2_]["Sort"]);
                     mallActList[param1] = [int(m_specialAct[_loc2_]["SoulId"]),int(m_specialAct[_loc2_]["ActId"])];
                  }
               }
            }
            _loc2_++;
         }
      }
      
      public function actMallList(param1:int) : Array
      {
         if(this.mallActList[param1] == null)
         {
            getSpecialActList(param1);
         }
         return mallActList[param1];
      }
      
      public function actList(param1:int) : Array
      {
         if(this.m_specialArr[param1] == null)
         {
            getSpecialActList(param1);
         }
         var _loc2_:Array = m_specialArr[param1];
         return _loc2_.sort(compare);
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         var _loc4_:Object = param1[0];
         var _loc3_:Object = param2[0];
         return int(_loc3_["Sort"]) - int(_loc4_["Sort"]);
      }
   }
}

