package utils
{
   import Loading.LoadingConf;
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.versionData.Version;
   import flash.geom.Point;
   import func.fashionRoom.FashionDataControl;
   import func.hell.hellMap.HellMapControl;
   import func.kingdom.data.KingdomDataControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   import ui.adventureUnify.AdventureUnifyControl;
   import ui.commonComponent.CommonTimeSection;
   import ui.mainUI.MainUIContorl;
   import ui.prompt.PromptControl;
   
   public class CommonUtils
   {
      
      private static const PACKAGE_STR:String = "utils.ByteArrayUtils";
      
      private static const NUMBER_STR:Array = ["0","1","2","3","4","5","6","7","8","9"];
      
      private static const CHARACTER_STR:Array = ["A","C","F","G","H","S","D","Y","X","P"];
      
      private static var m_chineseNumArr:Array = ["零","一","二","三","四","五","六","七","八","九","十","百","千","万"];
      
      private static var m_chineseDigitArr:Array = ["","十","百","千","万"];
      
      public function CommonUtils()
      {
         super();
      }
      
      public static function readRewardArrFromXML(param1:String) : Array
      {
         var _loc6_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:Array = [];
         var _loc3_:Array = StringUtil.extractStringToArray(param1,";");
         for each(var _loc5_:String in _loc3_)
         {
            _loc6_ = StringUtil.extractStringToIntArray(_loc5_);
            _loc4_ = GameData.g_propList.getProp(_loc6_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc6_[1];
               if(_loc4_.ItemKind2 == 16)
               {
                  _loc4_.getDefaultSkill();
                  _loc4_.soulBallLv = 1;
               }
               _loc2_.push(_loc4_);
            }
            else
            {
               PromptControl.getInstance().debugText("表里配置的奖励不存在，天晓得是哪张表");
            }
         }
         return _loc2_;
      }
      
      public static function readRewardVecFromXML(param1:String) : Vector.<PropBaseData>
      {
         var _loc6_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         var _loc3_:Array = StringUtil.extractStringToArray(param1,";");
         for each(var _loc5_:String in _loc3_)
         {
            _loc6_ = StringUtil.extractStringToNumberArray(_loc5_);
            _loc4_ = GameData.g_propList.getProp(_loc6_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc6_[1];
               if(_loc4_.ItemKind2 == 16)
               {
                  _loc4_.getDefaultSkill();
                  _loc4_.soulBallLv = 1;
                  if(_loc6_[2])
                  {
                     _loc4_.soulBallQuality = int(_loc6_[2] * 100);
                  }
               }
               _loc2_.push(_loc4_);
            }
            else
            {
               PromptControl.getInstance().debugText("表里配置的奖励不存在，天晓得是哪张表");
            }
         }
         return _loc2_;
      }
      
      public static function insertBySequence(param1:Array, param2:*, param3:Object, param4:Boolean = true) : void
      {
         var _loc5_:int = 0;
         if(param4)
         {
            if(param1.length == 0)
            {
               param1.push(param2);
            }
            else
            {
               _loc5_ = 0;
               while(_loc5_ < param1.length)
               {
                  if(param2[param3] < param1[_loc5_][param3])
                  {
                     param1.splice(_loc5_,0,param2);
                     break;
                  }
                  if(_loc5_ == param1.length - 1)
                  {
                     param1.push(param2);
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      public static function checkHasOwnProperties(param1:Object, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            if(!param1.hasOwnProperty(param2[_loc3_]))
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public static function readRewardTypeFromXML(param1:String) : Array
      {
         var _loc7_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:Array = StringUtil.extractStringToArray(param1,";");
         for each(var _loc6_:String in _loc4_)
         {
            _loc7_ = StringUtil.extractStringToIntArray(_loc6_);
            if(!_loc3_[_loc7_[0]])
            {
               _loc3_[_loc7_[0]] = true;
               _loc5_ = GameData.g_propList.getProp(_loc7_[0]);
               _loc2_.push(_loc5_);
            }
         }
         return _loc2_;
      }
      
      public static function checkBagEnoughWithId(param1:Array, param2:Boolean = true) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         if(!param1)
         {
            return true;
         }
         for each(var _loc7_:Array in param1)
         {
            _loc6_ = GameData.g_propList.getProp(_loc7_[0]);
            if(_loc6_)
            {
               if(_loc6_.itemId > 12)
               {
                  _loc5_++;
                  if(_loc6_.ItemKind1 == 1 && _loc6_.ItemKind2 != 16)
                  {
                     _loc4_ += FashionDataControl.getInstance().getExtraStationWithItem(_loc7_[0],_loc7_[1]);
                  }
                  else if(_loc6_.ItemKind1 != 15)
                  {
                     if(_loc6_.ItemKind1 != 18)
                     {
                        if(_loc6_.ItemKind2 != 71)
                        {
                           if(_loc6_.ItemKind2 != 154)
                           {
                              _loc3_ += DataBackpackControl.getInstance().getExtraStationWithItem(_loc7_[0],_loc7_[1]);
                           }
                        }
                     }
                  }
               }
            }
         }
         return checkBagEnoughWithNum(_loc3_,_loc4_,_loc5_,param2);
      }
      
      public static function checkBagEnoughWithPropVec(param1:Vector.<PropBaseData>, param2:Boolean = true) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         if(!param1)
         {
            return true;
         }
         for each(var _loc7_:PropBaseData in param1)
         {
            _loc6_ = _loc7_;
            if(_loc6_)
            {
               if(_loc6_.itemId > 12)
               {
                  _loc5_++;
                  if(_loc6_.ItemKind1 == 1 && _loc6_.ItemKind2 != 16)
                  {
                     _loc4_ += FashionDataControl.getInstance().getExtraStationWithItem(_loc6_.itemId,_loc6_.curHeapNum);
                  }
                  else if(_loc6_.ItemKind1 != 15)
                  {
                     if(_loc6_.ItemKind1 != 18)
                     {
                        if(_loc6_.ItemKind2 != 71)
                        {
                           _loc3_ += DataBackpackControl.getInstance().getExtraStationWithItem(_loc6_.itemId,_loc6_.curHeapNum);
                        }
                     }
                  }
               }
            }
         }
         return checkBagEnoughWithNum(_loc3_,_loc4_,_loc5_,param2);
      }
      
      public static function checkBagEnoughWithData(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!param1)
         {
            return true;
         }
         for each(var _loc4_:PropBaseData in param1)
         {
            if(_loc4_)
            {
               if(_loc4_.itemId > 12)
               {
                  if(_loc4_.ItemKind1 == 1 && _loc4_.ItemKind2 != 16)
                  {
                     _loc3_ += FashionDataControl.getInstance().getExtraStationWithItem(_loc4_.itemId,_loc4_.curHeapNum);
                  }
                  else if(_loc4_.ItemKind1 != 15)
                  {
                     if(_loc4_.ItemKind1 != 18)
                     {
                        if(_loc4_.ItemKind2 != 71)
                        {
                           _loc2_ += DataBackpackControl.getInstance().getExtraStationWithItem(_loc4_.itemId,_loc4_.curHeapNum);
                        }
                     }
                  }
               }
            }
         }
         return checkBagEnoughWithNum(_loc2_,_loc3_);
      }
      
      public static function checkBagEnoughWithNum(param1:int, param2:int, param3:int = 0, param4:Boolean = true) : Boolean
      {
         if(param3 > 0 && DataBackpackControl.getInstance().getEmptyStationCount() < 0)
         {
            if(param4)
            {
               HintTextControl.getInstance().showMsgByIdArg(713,[param3],StaticModule.BackPackModule.openOrClosePanel);
            }
            return false;
         }
         if(param1 > 0 && DataBackpackControl.getInstance().getEmptyStationCount() < param1)
         {
            if(param4)
            {
               HintTextControl.getInstance().showMsgByIdArg(713,[param1],StaticModule.BackPackModule.openOrClosePanel);
            }
            return false;
         }
         if(param2 > 0 && FashionDataControl.getInstance().getEmptyStationCount() < param2)
         {
            if(param4)
            {
               PromptControl.getInstance().autoDestroyText("你的时装背包满了");
            }
            return false;
         }
         return true;
      }
      
      public static function closeAllPanel() : void
      {
         ModuleManager.getInstance().closePanel(StaticModule.name_HunterSoul);
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
         PracticeTowerControl.getInstance().closePanel();
         GPControl.getInstance().closePanel();
         AdventureMapContorl.getInstance().closePanel();
         AdventureUnifyControl.getInstance().closePanel();
         RoomControl.getInstance().closePanel();
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulCatch);
         ModuleManager.getInstance().closePanel(StaticModule.name_SkillLearn);
         ModuleManager.getInstance().closePanel(StaticModule.name_SoulLevelUp);
         PopUpControl.closeAllPopUpPanel();
         MainUIContorl.getInstance().openPanel();
      }
      
      public static function getRandomInRange(param1:int, param2:int) : int
      {
         return Math.floor((Math.random() - 0) * (param2 - param1 + 1)) + param1;
      }
      
      public static function checkIsDebugVer() : Boolean
      {
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            return true;
         }
         return false;
      }
      
      public static function getChineseNumStr(param1:int) : String
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:String = "";
         var _loc2_:int = param1;
         var _loc4_:String = param1.toString();
         var _loc3_:int = _loc4_.length;
         _loc6_ = _loc3_;
         while(_loc6_ > 0)
         {
            _loc7_ = _loc2_ / Math.pow(10,_loc6_ - 1);
            _loc5_ = _loc6_ - 1;
            if(_loc5_ >= m_chineseDigitArr.length)
            {
               _loc5_ = (_loc5_ + 1) % m_chineseDigitArr.length;
            }
            _loc8_ += m_chineseNumArr[_loc7_];
            _loc8_ = _loc8_ + m_chineseDigitArr[_loc5_];
            _loc2_ %= Math.pow(10,_loc6_ - 1);
            if(_loc2_ == 0)
            {
               break;
            }
            if(_loc2_.toString().length < _loc6_ - 1)
            {
               _loc6_ = _loc2_.toString().length + 1;
               if(_loc2_ != 0)
               {
                  _loc8_ += "零";
               }
            }
            _loc6_--;
         }
         if(_loc8_.length >= 2 && _loc8_.charAt(0) == "一")
         {
            _loc8_ = _loc8_.substr(1);
         }
         return _loc8_;
      }
      
      public static function getTimeDesc() : String
      {
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc2_:String = DateManage.getInstance().getDateStr(_loc1_);
         return _loc2_ + (" " + _loc1_.getHours() + ":" + _loc1_.getMinutes() + ":" + _loc1_.getSeconds());
      }
      
      public static function getServerDesc() : String
      {
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer || Version.getVersionName() == "?v=null")
         {
            return "测试服";
         }
         return "正式服";
      }
      
      public static function getChangeTimeFormat(param1:int, param2:int = 1, param3:int = -1) : String
      {
         var _loc9_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Date = null;
         var _loc14_:String = null;
         var _loc11_:Array = null;
         var _loc8_:int = 0;
         _loc4_ = null;
         _loc14_ = null;
         _loc11_ = null;
         _loc8_ = 0;
         _loc4_ = null;
         _loc14_ = null;
         _loc11_ = null;
         _loc8_ = 0;
         var _loc5_:int = param1;
         if(param1 <= 0)
         {
            return "00:00:00";
         }
         var _loc12_:int = param1 / 86400;
         param1 -= _loc12_ * 86400;
         var _loc15_:int = param1 / 3600;
         param1 -= _loc15_ * 3600;
         var _loc10_:int = param1 / 60;
         param1 -= _loc10_ * 60;
         var _loc7_:int = param1;
         var _loc13_:String = "";
         switch(param2 - 1)
         {
            case 0:
               _loc13_ = getTimeFormat(_loc15_) + ":" + getTimeFormat(_loc10_) + ":" + getTimeFormat(_loc7_);
               break;
            case 1:
               if(param3 == -1)
               {
                  param3 = 4;
               }
               _loc9_ = [];
               if(_loc12_ > 0)
               {
                  _loc9_.push(_loc12_ + "天");
               }
               if(_loc15_ > 0)
               {
                  _loc9_.push(_loc15_ + "小时");
               }
               if(_loc10_ > 0)
               {
                  _loc9_.push(_loc10_ + "分");
               }
               _loc9_.push(_loc7_ + "秒");
               _loc6_ = 0;
               while(_loc6_ < _loc9_.length)
               {
                  if(_loc6_ < param3)
                  {
                     _loc13_ += _loc9_[_loc6_];
                  }
                  _loc6_++;
               }
               break;
            case 2:
               if(param3 == -1)
               {
                  param3 = 6;
               }
               _loc4_ = new Date(_loc5_ * 1000);
               _loc14_ = "";
               _loc11_ = ["年","月","日","时","分","秒"];
               _loc8_ = 0;
               while(_loc8_ < param3)
               {
                  _loc14_ += "{" + _loc8_ + "}" + _loc11_[_loc8_];
                  _loc8_++;
               }
               _loc13_ = StringUtil.format(_loc14_,_loc4_.fullYear,_loc4_.month + 1,_loc4_.date,_loc4_.hours,_loc4_.minutes,_loc4_.seconds);
               break;
            case 3:
               if(param3 == -1)
               {
                  param3 = 4;
               }
               _loc4_ = new Date(_loc5_ * 1000);
               _loc14_ = "";
               _loc11_ = ["年","月","日","时"];
               _loc8_ = 0;
               while(_loc8_ < param3)
               {
                  _loc14_ += "{" + _loc8_ + "}" + _loc11_[_loc8_];
                  _loc8_++;
               }
               _loc13_ = StringUtil.format(_loc14_,_loc4_.fullYear,_loc4_.month + 1,_loc4_.date,_loc4_.hours);
               break;
            case 4:
               if(param3 == -1)
               {
                  param3 = 2;
               }
               _loc4_ = new Date(_loc5_ * 1000);
               _loc14_ = "";
               _loc11_ = ["月","日"];
               _loc8_ = 0;
               while(_loc8_ < param3)
               {
                  _loc14_ += "{" + _loc8_ + "}" + _loc11_[_loc8_];
                  _loc8_++;
               }
               _loc13_ = StringUtil.format(_loc14_,_loc4_.month + 1,_loc4_.date);
         }
         return _loc13_;
      }
      
      private static function getTimeFormat(param1:int) : String
      {
         if(param1 > 9)
         {
            return "" + param1;
         }
         return "0" + param1;
      }
      
      public static function countDistance(param1:Point, param2:Point) : Number
      {
         return Math.sqrt(Math.pow(param1.y - param2.y,2) + Math.pow(param1.x - param2.x,2));
      }
      
      public static function getRandomInMultiRange(param1:Vector.<Range>) : int
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Range = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc8_ = param1[_loc4_];
            _loc5_ = int(_loc4_ <= 0 ? 0 : _loc3_[_loc4_ - 1]);
            _loc3_.push(Math.abs(_loc8_.end - _loc8_.start) + 1 + _loc5_);
            _loc7_ += Math.abs(_loc8_.end - _loc8_.start) + 1;
            _loc4_++;
         }
         var _loc2_:int = getRandomInRange(0,_loc7_);
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            if(_loc2_ <= _loc3_[_loc6_])
            {
               break;
            }
            _loc6_++;
         }
         return getRandomInRange(param1[_loc6_].start,param1[_loc6_].end);
      }
      
      public static function getBlockSet(param1:Vector.<Range>, param2:Range) : Vector.<Range>
      {
         var _loc4_:int = 0;
         var _loc5_:Range = null;
         var _loc3_:Vector.<Range> = new Vector.<Range>();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_] as Range;
            if(param2.start >= _loc5_.start && param2.end <= _loc5_.end)
            {
               _loc3_.push(new Range(_loc5_.start,param2.start));
               _loc3_.push(new Range(param2.end,_loc5_.end));
            }
            else if(!(param2.start <= _loc5_.start && param2.end >= _loc5_.end))
            {
               if(param2.start >= _loc5_.start && param2.start <= _loc5_.end && param2.end >= _loc5_.end)
               {
                  _loc3_.push(new Range(_loc5_.start,param2.start));
               }
               else if(param2.start <= _loc5_.start && param2.end <= _loc5_.end && param2.end >= _loc5_.start)
               {
                  _loc3_.push(new Range(param2.end,_loc5_.end));
               }
               else if(param2.end <= _loc5_.start || param2.start >= _loc5_.end)
               {
                  _loc3_.push(_loc5_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getCountByResId(param1:int) : int
      {
         if(param1 == 30122)
         {
            return HellMapControl.getInstance().funcData.exchangeNum;
         }
         if(param1 == 7)
         {
            return GameData.me.woodL;
         }
         if(param1 == 9)
         {
            return GameData.me.foodL;
         }
         if(param1 == 33 || param1 == 34)
         {
            return KingdomDataControl.getInstance().getRealResNumByType(param1);
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public static function bubbleSort(param1:Array, param2:String) : Array
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:* = undefined;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.length - _loc4_ - 1)
            {
               if(param1[_loc5_][param2] > param1[_loc5_ + 1][param2])
               {
                  _loc3_ = param1[_loc5_];
                  param1[_loc5_] = param1[_loc5_ + 1];
                  param1[_loc5_ + 1] = _loc3_;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return param1;
      }
      
      public static function readTimeSectionVec(param1:String) : Vector.<CommonTimeSection>
      {
         var _loc4_:CommonTimeSection = null;
         var _loc10_:Array = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc8_:String = null;
         var _loc7_:Vector.<CommonTimeSection> = new Vector.<CommonTimeSection>();
         var _loc2_:Array = StringUtil.extractStringToArray(param1,";");
         for each(var _loc9_:String in _loc2_)
         {
            _loc4_ = new CommonTimeSection();
            _loc10_ = StringUtil.extractStringToIntArray(_loc9_);
            if(_loc10_.length == 4)
            {
               _loc4_.timeArr = _loc10_;
               _loc6_ = _loc10_[0] >= 10 ? _loc10_[0].toString() : "0" + _loc10_[0];
               _loc5_ = _loc10_[1] >= 10 ? _loc10_[1].toString() : "0" + _loc10_[1];
               _loc3_ = _loc10_[2] >= 10 ? _loc10_[2].toString() : "0" + _loc10_[2];
               _loc8_ = _loc10_[3] >= 10 ? _loc10_[3].toString() : "0" + _loc10_[3];
               _loc4_.timeStr = StringUtil.format("{0}:{1}~{2}:{3}",_loc6_,_loc5_,_loc3_,_loc8_);
               _loc7_.push(_loc4_);
            }
         }
         return _loc7_;
      }
      
      public static function getBadDefaultName() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "违规";
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(_loc2_ % 2 == 0)
            {
               _loc1_ += NUMBER_STR[int(Math.random() * 10)];
            }
            else
            {
               _loc1_ += CHARACTER_STR[int(Math.random() * 10)];
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

