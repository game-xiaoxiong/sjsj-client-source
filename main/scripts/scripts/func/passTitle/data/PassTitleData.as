package func.passTitle.data
{
   import cfg.Global;
   import data.GameData;
   import func.passTitle.PassTitleControl;
   
   public class PassTitleData
   {
      
      public static var m_maxPage:int;
      
      private static var g_titleArr:Array;
      
      private static var g_otherTitleArr:Array;
      
      private static var g_weiTitleArr:Array;
      
      private static var g_wuTitleArr:Array;
      
      private static var g_shuTitleArr:Array;
      
      private static var g_qunTitleArr:Array;
      
      private static var g_activityTitleArr:Array;
      
      private static var g_ownTitleArr:Array;
      
      private static var g_ownActivityArr:Array;
      
      private static var g_ownPkArr:Array;
      
      private static var g_ownAchieveArr:Array;
      
      private static var g_showTitleArr:Array;
      
      private static var g_showActivityArr:Array;
      
      private static var g_showPkArr:Array;
      
      private static var g_showAchieveArr:Array;
      
      private static var g_overTitleArr:Array;
      
      private static var g_overActivityArr:Array;
      
      private static var g_overPkArr:Array;
      
      private static var g_overAchieveArr:Array;
      
      private var m_id:int;
      
      private var m_titleId:int;
      
      private var m_desc:String;
      
      private var m_nation:int;
      
      private var m_showType:int;
      
      private var m_getWay:String;
      
      private var m_tage:int;
      
      private var m_tag:int;
      
      private var m_index:int;
      
      private var m_resId:String;
      
      private var m_overdue:int;
      
      private var m_order:int;
      
      private var m_wuShuangSoulId:String;
      
      private var m_mallId:int;
      
      private var m_scale:Number = 1;
      
      private var m_positionTopX:Number = 0;
      
      private var m_positionTopY:Number = 0;
      
      private var m_positionBotX:Number = 0;
      
      private var m_positionBotY:Number = 0;
      
      public function PassTitleData()
      {
         super();
      }
      
      private static function initConfig() : void
      {
         var _loc1_:PassTitleData = null;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         _loc4_ = 0;
         var _loc5_:Array = null;
         _loc4_ = 0;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propTitle");
         g_titleArr = [];
         g_otherTitleArr = [];
         g_weiTitleArr = [];
         g_wuTitleArr = [];
         g_shuTitleArr = [];
         g_qunTitleArr = [];
         g_activityTitleArr = [];
         g_ownTitleArr = [];
         g_showTitleArr = [];
         g_overTitleArr = [];
         g_ownActivityArr = [];
         g_ownPkArr = [];
         g_ownAchieveArr = [];
         g_showActivityArr = [];
         g_showPkArr = [];
         g_showAchieveArr = [];
         g_overActivityArr = [];
         g_overPkArr = [];
         g_overAchieveArr = [];
         if(!_loc2_)
         {
            return;
         }
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ is String)
            {
               continue;
            }
            _loc1_ = new PassTitleData();
            _loc1_.m_id = _loc3_.ID;
            _loc1_.m_titleId = _loc3_.TitleID;
            _loc1_.m_desc = _loc3_.Desc;
            _loc1_.m_nation = _loc3_.Nation;
            _loc1_.m_showType = _loc3_.ShowType;
            _loc1_.m_getWay = _loc3_.GetWay;
            _loc1_.m_tag = _loc3_.Tag;
            _loc1_.m_tage = 0;
            _loc1_.m_index = _loc3_.Index;
            _loc1_.m_resId = String(_loc3_.ResId);
            _loc1_.m_overdue = _loc3_.Overdue;
            _loc1_.m_order = _loc3_.Order;
            _loc1_.m_wuShuangSoulId = String(_loc3_.SoulId);
            _loc1_.m_mallId = int(_loc3_.MallId);
            if(_loc3_.Scale)
            {
               _loc1_.m_scale = Number(_loc3_.Scale);
            }
            if(_loc3_.Pos1X)
            {
               _loc1_.m_positionTopX = Number(_loc3_.Pos1X);
            }
            if(_loc3_.Pos1Y)
            {
               _loc1_.m_positionTopY = Number(_loc3_.Pos1Y);
            }
            if(_loc3_.Pos2X)
            {
               _loc1_.m_positionBotX = Number(_loc3_.Pos2X);
            }
            if(_loc3_.Pos2Y)
            {
               _loc1_.m_positionBotY = Number(_loc3_.Pos2Y);
            }
            g_titleArr.push(_loc1_);
            if(_loc1_.m_overdue == 0)
            {
               g_showTitleArr.push(_loc1_);
            }
            if(_loc1_.nation == 5)
            {
               g_weiTitleArr.push(_loc1_);
               g_wuTitleArr.push(_loc1_);
               g_shuTitleArr.push(_loc1_);
               g_qunTitleArr.push(_loc1_);
            }
            if(_loc1_.m_tag == 1 || _loc1_.m_tag == 2)
            {
               if(_loc1_.m_overdue == 0)
               {
                  g_showActivityArr.push(_loc1_);
               }
            }
            if(_loc1_.m_tag == 3)
            {
               g_showPkArr.push(_loc1_);
            }
            if(_loc1_.m_tag == 4)
            {
               g_showAchieveArr.push(_loc1_);
            }
            _loc7_ = PassTitleControl.getInstance().ownTitleArray;
            if(_loc7_)
            {
               if(_loc7_.length != 0)
               {
                  if(_loc1_.m_nation == GameData.me.country && _loc1_.m_nation > 0 || _loc1_.m_nation == 0)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc7_.length)
                     {
                        if(_loc1_.m_titleId == _loc7_[_loc4_])
                        {
                           _loc1_.m_tage = 1;
                           g_ownTitleArr.push(_loc1_);
                           if(_loc1_.m_tag == 1 || _loc1_.m_tag == 2)
                           {
                              if(_loc1_.m_overdue == 0)
                              {
                                 g_ownActivityArr.push(_loc1_);
                              }
                           }
                           if(_loc1_.m_tag == 3)
                           {
                              g_ownPkArr.push(_loc1_);
                           }
                           if(_loc1_.m_tag == 4)
                           {
                              g_ownAchieveArr.push(_loc1_);
                           }
                        }
                        _loc4_++;
                     }
                  }
               }
            }
            _loc6_ = PassTitleControl.getInstance().overTitleArray;
            if(_loc6_)
            {
               if(_loc6_.length != 0)
               {
                  if(_loc1_.m_nation == GameData.me.country && _loc1_.m_nation > 0 || _loc1_.m_nation == 0)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc6_.length)
                     {
                        if(_loc1_.m_titleId == _loc6_[_loc4_])
                        {
                           _loc1_.m_tage = 2;
                           g_overTitleArr.push(_loc1_);
                           if(_loc1_.m_tag == 1 || _loc1_.m_tag == 2)
                           {
                              g_overActivityArr.push(_loc1_);
                           }
                           if(_loc1_.m_tag == 3)
                           {
                              g_overPkArr.push(_loc1_);
                           }
                           if(_loc1_.m_tag == 4)
                           {
                              g_overAchieveArr.push(_loc1_);
                           }
                        }
                        _loc4_++;
                     }
                  }
               }
            }
            _loc5_ = PassTitleControl.getInstance().activityTitleArray;
            if(_loc5_)
            {
               if(_loc5_.length != 0)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _loc5_.length)
                  {
                     if(_loc1_.m_titleId == _loc5_[_loc4_])
                     {
                        _loc1_.m_tage = 3;
                        g_activityTitleArr.push(_loc1_);
                     }
                     _loc4_++;
                  }
               }
            }
            if(_loc1_.m_titleId >= 91 && _loc1_.m_titleId <= 93)
            {
               g_activityTitleArr.push(_loc1_);
            }
            switch(_loc1_.nation)
            {
               case 0:
                  g_otherTitleArr.push(_loc1_);
                  break;
               case 1:
                  g_weiTitleArr.push(_loc1_);
                  break;
               case 2:
                  g_shuTitleArr.push(_loc1_);
                  break;
               case 3:
                  g_wuTitleArr.push(_loc1_);
                  break;
               case 4:
                  g_qunTitleArr.push(_loc1_);
            }
         }
         g_showTitleArr.sort(compare);
         g_ownTitleArr.sort(compare);
         g_overTitleArr.sort(compare);
         g_activityTitleArr.sort(compare);
         g_showActivityArr.sort(compare);
         g_showPkArr.sort(compare);
         g_showAchieveArr.sort(compare);
         g_ownActivityArr.sort(compare);
         g_ownPkArr.sort(compare);
         g_ownAchieveArr.sort(compare);
         g_overActivityArr.sort(compare);
         g_overPkArr.sort(compare);
         g_overAchieveArr.sort(compare);
      }
      
      private static function compare(param1:PassTitleData, param2:PassTitleData) : int
      {
         if(param1.m_order == param2.m_order)
         {
            return param2.id - param1.id;
         }
         return param1.m_order - param2.m_order;
      }
      
      public static function getTitleResId(param1:int) : String
      {
         var _loc2_:String = "";
         var _loc3_:PassTitleData = getTitleDataById(param1);
         if(_loc3_)
         {
            _loc2_ = _loc3_.resId;
         }
         return _loc2_;
      }
      
      public static function getWheelTitleResId(param1:int) : String
      {
         var _loc2_:String = "";
         var _loc3_:PassTitleData = getTitleDataById(param1);
         if(_loc3_)
         {
            _loc2_ = _loc3_.resId;
         }
         return _loc2_;
      }
      
      public static function getTitleScale(param1:int) : Number
      {
         var _loc2_:PassTitleData = getTitleDataById(param1);
         if(_loc2_)
         {
            return _loc2_.scale;
         }
         return 1;
      }
      
      public static function getTitlePositionTopX(param1:int) : Number
      {
         var _loc2_:PassTitleData = getTitleDataById(param1);
         if(_loc2_)
         {
            return _loc2_.positionTopX;
         }
         return 0;
      }
      
      public static function getTitlePositionTopY(param1:int) : Number
      {
         var _loc2_:PassTitleData = getTitleDataById(param1);
         if(_loc2_)
         {
            return _loc2_.positionTopY;
         }
         return 0;
      }
      
      public static function getTitlePositionBotX(param1:int) : Number
      {
         var _loc2_:PassTitleData = getTitleDataById(param1);
         if(_loc2_)
         {
            return _loc2_.positionBotX;
         }
         return 0;
      }
      
      public static function getTitlePositionBotY(param1:int) : Number
      {
         var _loc2_:PassTitleData = getTitleDataById(param1);
         if(_loc2_)
         {
            return _loc2_.positionBotY;
         }
         return 0;
      }
      
      public static function getTitleDataById(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         for each(var _loc2_:PassTitleData in g_titleArr)
         {
            if(_loc2_.titleId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getActivityTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().activityTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_activityTitleArr[param1];
      }
      
      public static function getActivityTitleDataLength() : int
      {
         initConfig();
         return g_activityTitleArr.length;
      }
      
      public static function getShowTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showTitleArr[param1];
      }
      
      public static function getShowTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showTitleArr.length;
      }
      
      public static function getShowActivity(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showActivityArr[param1];
      }
      
      public static function getShowActivityLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showActivityArr.length;
      }
      
      public static function getShowPk(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showPkArr[param1];
      }
      
      public static function getShowPkLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showPkArr.length;
      }
      
      public static function getShowAchieve(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showAchieveArr[param1];
      }
      
      public static function getShowAchieveLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_showAchieveArr.length;
      }
      
      public static function getOwnTitleDataByIndex(param1:int) : PassTitleData
      {
         initConfig();
         return g_ownTitleArr[param1];
      }
      
      public static function getOwnTitleDataLength() : int
      {
         initConfig();
         return g_ownTitleArr.length;
      }
      
      public static function getOwnTitleData() : Array
      {
         initConfig();
         return g_ownTitleArr;
      }
      
      public static function getOwnActivity(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().ownTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_ownActivityArr[param1];
      }
      
      public static function getOwnActivityLength() : int
      {
         initConfig();
         return g_ownActivityArr.length;
      }
      
      public static function getOwnPk(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().ownTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_ownPkArr[param1];
      }
      
      public static function getOwnPkLength() : int
      {
         initConfig();
         return g_ownPkArr.length;
      }
      
      public static function getOwnAchieve(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().ownTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_ownAchieveArr[param1];
      }
      
      public static function getOwnAchieveLength() : int
      {
         initConfig();
         return g_ownAchieveArr.length;
      }
      
      public static function getOverTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().overTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_overTitleArr[param1];
      }
      
      public static function getOverTitleDataLength() : int
      {
         initConfig();
         return g_overTitleArr.length;
      }
      
      public static function getOverActivity(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().overTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_overActivityArr[param1];
      }
      
      public static function getOverActivityLength() : int
      {
         initConfig();
         return g_overActivityArr.length;
      }
      
      public static function getOverPk(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().overTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_overPkArr[param1];
      }
      
      public static function getOverPkLength() : int
      {
         initConfig();
         return g_overPkArr.length;
      }
      
      public static function getOverAchieve(param1:int) : PassTitleData
      {
         if(!PassTitleControl.getInstance().overTitleArray || !g_titleArr)
         {
            initConfig();
         }
         return g_overAchieveArr[param1];
      }
      
      public static function getOverAchieveLength() : int
      {
         initConfig();
         return g_overAchieveArr.length;
      }
      
      public static function getOtherTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_otherTitleArr[param1];
      }
      
      public static function getOtherTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_otherTitleArr.length;
      }
      
      public static function getWeiTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_weiTitleArr[param1];
      }
      
      public static function getWeiTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_weiTitleArr.length;
      }
      
      public static function getShuTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_shuTitleArr[param1];
      }
      
      public static function getShuTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_shuTitleArr.length;
      }
      
      public static function getWuTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_wuTitleArr[param1];
      }
      
      public static function getWuTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_wuTitleArr.length;
      }
      
      public static function getQunTitleDataByIndex(param1:int) : PassTitleData
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_qunTitleArr[param1];
      }
      
      public static function getQunTitleDataLength() : int
      {
         if(!g_titleArr)
         {
            initConfig();
         }
         return g_qunTitleArr.length;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get titleId() : int
      {
         return m_titleId;
      }
      
      public function get desc() : String
      {
         return m_desc;
      }
      
      public function get nation() : int
      {
         return m_nation;
      }
      
      public function get showType() : int
      {
         return m_showType;
      }
      
      public function get getWay() : String
      {
         return m_getWay;
      }
      
      public function get tage() : int
      {
         return m_tage;
      }
      
      public function get tag() : int
      {
         return m_tag;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get resId() : String
      {
         return m_resId;
      }
      
      public function get overdue() : int
      {
         return m_overdue;
      }
      
      public function get order() : int
      {
         return m_order;
      }
      
      public function get scale() : Number
      {
         return m_scale;
      }
      
      public function get wuShuangSoulId() : String
      {
         return m_wuShuangSoulId;
      }
      
      public function get mallId() : int
      {
         return m_mallId;
      }
      
      public function get positionTopX() : Number
      {
         return m_positionTopX;
      }
      
      public function get positionTopY() : Number
      {
         return m_positionTopY;
      }
      
      public function get positionBotX() : Number
      {
         return m_positionBotX;
      }
      
      public function get positionBotY() : Number
      {
         return m_positionBotY;
      }
   }
}

