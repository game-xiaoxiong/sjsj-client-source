package utils
{
   public class LunarTool
   {
      
      private static const LUNAR_INFO:Array = [19416,19168,42352,21717,53856,55632,91476,22176,39632,21970,19168,42422,42192,53840,119381,46400,54944,44450,38320,84343,18800,42160,46261,27216,27968,109396,11104,38256,21234,18800,25958,54432,59984,28309,23248,11104,100067,37600,116951,51536,54432,120998,46416,22176,107956,9680,37584,53938,43344,46423,27808,46416,86869,19872,42448,83315,21200,43432,59728,27296,44710,43856,19296,43748,42352,21088,62051,55632,23383,22176,38608,19925,19152,42192,54484,53840,54616,46400,46496,103846,38320,18864,43380,42160,45690,27216,27968,44870,43872,38256,19189,18800,25776,29859,59984,27480,21952,43872,38613,37600,51552,55636,54432,55888,30034,22176,43959,9680,37584,51893,43344,46240,47780,44368,21977,19360,42416,86390,21168,43312,31060,27296,44368,23378,19296,42726,42208,53856,60005,54576,23200,30371,38608,19415,19152,42192,118966,53840,54560,56645,46496,22224,21938,18864,42359,42160,43600,111189,27936,44448,84835,37744,18936,18800,25776,92326,59984,27424,108228
      ,43744,41696,53987,51552,54615,54432,55888,23893,22176,42704,21972,21200,43448,43344,111781,44368,21920,43940,42416,21168,45683,26928,29495,27296,44368,84821,19296,42352,21732,53600,59752,54560,55968,92838,22224,19168,43476,41680,53584,62034,54560];
      
      private static const MONTH_NAMES:Array = ["正月","二月","三月","四月","五月","六月","七月","八月","九月","十月","十一月","腊月"];
      
      private static const DAY_NAMES:Array = ["初一","初二","初三","初四","初五","初六","初七","初八","初九","初十","十一","十二","十三","十四","十五","十六","十七","十八","十九","二十","廿一","廿二","廿三","廿四","廿五","廿六","廿七","廿八","廿九","三十"];
      
      private static const TIAN_GAN:Array = ["甲","乙","丙","丁","戊","己","庚","辛","壬","癸"];
      
      private static const DI_ZHI:Array = ["子","丑","寅","卯","辰","巳","午","未","申","酉","戌","亥"];
      
      private static const ZODIAC_NAMES:Array = ["鼠","牛","虎","兔","龙","蛇","马","羊","猴","鸡","狗","猪"];
      
      public function LunarTool()
      {
         super();
      }
      
      public static function timestampToLunar(param1:Number) : Object
      {
         var _loc2_:Date = new Date(param1);
         return solarToLunar(_loc2_.getFullYear(),_loc2_.getMonth() + 1,_loc2_.getDate());
      }
      
      public static function solarToLunar(param1:int, param2:int, param3:int) : Object
      {
         if(param1 < 1900 || param1 > 2100)
         {
            throw new Error("年份必须在1900-2100年之间");
         }
         var _loc4_:Date = new Date(1900,0,31);
         var _loc5_:Date = new Date(param1,param2 - 1,param3);
         var _loc6_:int = Math.floor((_loc5_.getTime() - _loc4_.getTime()) / (1000 * 60 * 60 * 24));
         var _loc7_:int = 1900;
         var _loc8_:int = getLunarYearDays(_loc7_);
         while(_loc6_ >= _loc8_ && _loc7_ < 2100)
         {
            _loc6_ -= _loc8_;
            _loc7_++;
            _loc8_ = getLunarYearDays(_loc7_);
         }
         if(_loc6_ < 0)
         {
            _loc7_--;
            _loc6_ += getLunarYearDays(_loc7_);
         }
         var _loc9_:int = getLeapMonth(_loc7_);
         var _loc10_:int = 1;
         var _loc11_:Boolean = false;
         var _loc12_:int = getLunarMonthDays(_loc7_,_loc10_);
         while(_loc6_ >= _loc12_)
         {
            _loc6_ -= _loc12_;
            if(_loc9_ > 0 && _loc10_ == _loc9_ && !_loc11_)
            {
               _loc11_ = true;
               _loc12_ = getLeapMonthDays(_loc7_);
               if(_loc6_ >= _loc12_)
               {
                  _loc6_ -= _loc12_;
                  _loc11_ = false;
                  _loc10_++;
                  _loc12_ = getLunarMonthDays(_loc7_,_loc10_);
               }
            }
            else
            {
               _loc10_++;
               _loc12_ = getLunarMonthDays(_loc7_,_loc10_);
            }
         }
         var _loc13_:int = _loc6_ + 1;
         var _loc14_:String = MONTH_NAMES[_loc10_ - 1];
         if(_loc11_)
         {
            _loc14_ = "闰" + _loc14_;
         }
         var _loc15_:String = DAY_NAMES[_loc13_ - 1];
         var _loc16_:String = getGanZhiYear(_loc7_);
         var _loc17_:String = ZODIAC_NAMES[(_loc7_ - 4) % 12];
         return {
            "lunarYear":_loc7_,
            "lunarMonth":_loc10_,
            "lunarDay":_loc13_,
            "isLeap":_loc11_,
            "lunarYearChinese":_loc16_ + "年",
            "lunarMonthChinese":_loc14_,
            "lunarDayChinese":_loc15_,
            "zodiac":_loc17_,
            "fullLunar":_loc16_ + "年" + _loc14_ + _loc15_
         };
      }
      
      private static function getLunarYearDays(param1:int) : int
      {
         var _loc2_:int = 348;
         var _loc3_:int = int(LUNAR_INFO[param1 - 1900]);
         var _loc4_:int = 1;
         while(_loc4_ <= 12)
         {
            if(Boolean(_loc3_ >> 16 - _loc4_ & 1))
            {
               _loc2_ += 1;
            }
            _loc4_++;
         }
         var _loc5_:int = getLeapMonth(param1);
         if(_loc5_ > 0)
         {
            if(Boolean(_loc3_ >> 16 & 1))
            {
               _loc2_ += 30;
            }
            else
            {
               _loc2_ += 29;
            }
         }
         return _loc2_;
      }
      
      private static function getLunarMonthDays(param1:int, param2:int) : int
      {
         var _loc3_:int = int(LUNAR_INFO[param1 - 1900]);
         if(Boolean(_loc3_ >> 16 - param2 & 1))
         {
            return 30;
         }
         return 29;
      }
      
      private static function getLeapMonth(param1:int) : int
      {
         var _loc2_:int = int(LUNAR_INFO[param1 - 1900]);
         return _loc2_ & 0x0F;
      }
      
      private static function getLeapMonthDays(param1:int) : int
      {
         var _loc2_:int = int(LUNAR_INFO[param1 - 1900]);
         if(Boolean(_loc2_ >> 16 & 1))
         {
            return 30;
         }
         return 29;
      }
      
      private static function getGanZhiYear(param1:int) : String
      {
         var _loc2_:int = 1900;
         var _loc3_:int = (param1 - _loc2_ - 4) % 10;
         var _loc4_:int = (param1 - _loc2_) % 12;
         if(_loc3_ < 0)
         {
            _loc3_ += 10;
         }
         if(_loc4_ < 0)
         {
            _loc4_ += 12;
         }
         return TIAN_GAN[_loc3_] + DI_ZHI[_loc4_];
      }
      
      public static function getCurrentLunar() : Object
      {
         var _loc1_:Number = new Date().getTime();
         return timestampToLunar(_loc1_);
      }
   }
}

