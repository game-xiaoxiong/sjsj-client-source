package func.specialReward
{
   import cfg.Global;
   import control.ISpecialRewardControl;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import ui.newGuide.NewGuideControl;
   
   public class SpecialRewardControl implements ISpecialRewardControl
   {
      
      public static const REWARD_NATION:int = 1;
      
      public static const REWARD_TOWER:int = 2;
      
      public static const REWARD_GP:int = 3;
      
      public static const REWARD_BARRACKS:int = 4;
      
      public static const REWARD_DAY_TASK:int = 5;
      
      public static const REWARD_INVEST:int = 6;
      
      public static const CATCH_CAT_NEW:int = 7;
      
      public static const NEWSPAPER_NEW:int = 8;
      
      public static const REWARD_HANDBOOK:int = 9;
      
      public static const BLESSINGWALL:int = 16;
      
      public static const CHUOCHUOWO:int = 11;
      
      public static const QIXI:int = 12;
      
      public static const REWARD_CITY:int = 13;
      
      public static const SOS_CITY:int = 14;
      
      public static const BLS_UPGRADE:int = 15;
      
      public static const GP_REWARD:int = 16;
      
      public static const SPRINT_SIGN_IN:int = 17;
      
      public static const CATCH_SEAL:int = 18;
      
      public static const PLANT_TREE:int = 19;
      
      public static const FOOL_TREE:int = 20;
      
      public static const TAOYUAN_72:int = 21;
      
      public static const TIGERMACHINE:int = 22;
      
      public static const AWAKE_WEAPON_SIGN:int = 23;
      
      public static const YECHA_BTN:int = 24;
      
      public static const HOT_ACTIVITY_MAIN:int = 27;
      
      public static const MALL_BUY:int = 28;
      
      public static const MALL_BUY_TAG:int = 29;
      
      public static const HELL_MAP_BUTTON:int = 30;
      
      public static const LUCKY_SOUL:int = 31;
      
      public static const KINGDOM_ATTACK_MSG:int = 32;
      
      public static const FLIP_CARD:int = 33;
      
      public static const NEW_HANDBOOK:int = 34;
      
      public static const WOOD_REWARD:int = 35;
      
      public static const PURPLE_AXE:int = 36;
      
      public static const WEDDING_HONGBAO:int = 37;
      
      public static const WEDDING_QIANGQIN:int = 38;
      
      public static const REWARD_SEAL_LOTTERY:int = 39;
      
      public static const REWARD_SOUL_WALKED:int = 40;
      
      public static const REWARD_DESTINY_TRIAL:int = 41;
      
      public static const REWARD_WEEKCARD:int = 42;
      
      public static const ORDER_DISCOUNT:int = 43;
      
      public static const TRAINING_CAMP:int = 44;
      
      public static const AUCTION:int = 45;
      
      public static const SOUL_BACK_SURVER:int = 46;
      
      public static const RED_PACKET:int = 47;
      
      public static const FUBAOPOSTER:int = 100;
      
      public static const HELL_SEVEN_GOD:int = 101;
      
      public static const REWARD_MAGICWEEKCARD:int = 102;
      
      public static const ZHOUYUACTIVITY:int = 103;
      
      public static const ZONGZI:int = 104;
      
      public static const AUTUMN_HARVEST_FRUIT:int = 105;
      
      public static const INVITE_FRIENDS:int = 106;
      
      public static const DRIVEYEARDEAST:int = 107;
      
      public static const GOLDWEAPONRISE:int = 108;
      
      public static const NEWPALERSAVE:int = 109;
      
      public static const WEEKACTIVITY_LIMIT:int = 110;
      
      public static const VETERAN_RETURN:int = 111;
      
      public static const CHARGEREWARD:int = 112;
      
      public static const WU_DAO:int = 113;
      
      public static const SINGLE_CHARGE:int = 114;
      
      public static const CHRISTMAS2014:int = 115;
      
      public static const COLLCET_ZHANGLIAO:int = 116;
      
      public static const BOOK_APPOINT:int = 117;
      
      public static const TELPHONE_REWARD:int = 118;
      
      public static const THIRTEEN_HOURS:int = 119;
      
      public static const TAOBAO_PLAN:int = 120;
      
      public static const HOT_BLOOD:int = 121;
      
      public static const TaoYuan_FuLi:int = 122;
      
      public static const SEVEN_SIGN:int = 123;
      
      public static const ADVENTURE_CONTRACT:int = 124;
      
      public static const CHANG_CHENG:int = 125;
      
      public static const MOON_REUNION:int = 126;
      
      public static const MI_ZANG:int = 127;
      
      public static const FIVE_YEAR_OORDER:int = 128;
      
      public static const FIRE_WORK:int = 129;
      
      public static const DRAW_LOTS:int = 130;
      
      public static const DESPERATE_PASS:int = 131;
      
      public static const NEW_YEAR:int = 132;
      
      public static const LANTERN_FESTIVAL:int = 133;
      
      public static const CHARGE_GIFT:int = 134;
      
      public static const FULI_CENTER:int = 135;
      
      public static const CHIBI:int = 136;
      
      public static const WILD_HUNTER:int = 137;
      
      public static const PLATFORM_COMMANDER:int = 138;
      
      public static const LABORGLORY:int = 139;
      
      public static const QIHUN_PASS:int = 140;
      
      public static const CHAOS_DEMON:int = 141;
      
      public static const REWARD_BASE:int = 1000;
      
      private static var g_instance:SpecialRewardControl;
      
      public static const HOT_ACTIVITY:Array = [24,25,26];
      
      private var m_tipMcArr:Array;
      
      private var m_newMcArr:Array;
      
      private var m_hasSpecialRewardArr:Array;
      
      private var m_panelArr:Array;
      
      private var m_specialRewardBoxArr:Array;
      
      private var m_specialListArr:Array;
      
      private var m_rewardDataArr:Array;
      
      private var m_rewardIndexArr:Array;
      
      private var m_bagGift:Object = {};
      
      private var m_objBagGift:Object;
      
      public function SpecialRewardControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_tipMcArr = [];
         m_newMcArr = [];
         m_hasSpecialRewardArr = [];
         m_specialRewardBoxArr = [];
         m_specialListArr = [];
         m_panelArr = [];
      }
      
      public static function getInstance() : SpecialRewardControl
      {
         if(!g_instance)
         {
            g_instance = new SpecialRewardControl();
         }
         return g_instance;
      }
      
      public function requestRewardData() : void
      {
         Global.g_LocalEvents.addEventListener("TIME_CHANGE",onTimeChange);
      }
      
      private function onTimeChange(param1:LocalEvent) : void
      {
         this.receiveRewardList(this.m_specialListArr);
      }
      
      public function receiveRewardList(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = this.rewardIndexArr;
         for each(var _loc3_:int in _loc2_)
         {
            _loc4_ = int(param1[_loc3_]);
            this.receiveReward(_loc3_,_loc4_,false);
         }
         this.checkPosition();
      }
      
      public function receiveReward(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:MovieClip = null;
         var _loc6_:SpecialRewardMcItem = null;
         m_specialListArr[param1] = param2;
         var _loc5_:int = 1 - param2;
         if(_loc5_ > 0 && this.checkIsInTime(param1) && GameData.me.maxSoulLevel >= 30)
         {
            if(!m_specialRewardBoxArr[param1])
            {
               _loc4_ = Global.g_ResourcesManager.getResForDisObj("Interface1_SpecialReward_Mc") as MovieClip;
               Global.g_SceneManager.addChildToScene(_loc4_,9);
               m_specialRewardBoxArr[param1] = new SpecialRewardMcItem(_loc4_,param1 + 1000);
            }
            _loc6_ = m_specialRewardBoxArr[param1];
            _loc6_.visible = true;
         }
         else if(m_specialRewardBoxArr[param1])
         {
            _loc6_ = m_specialRewardBoxArr[param1];
            _loc6_.visible = false;
         }
         if(param3)
         {
            this.checkPosition();
         }
      }
      
      private function checkPosition() : void
      {
         var _loc1_:int = 0;
         for each(var _loc2_:SpecialRewardMcItem in m_specialRewardBoxArr)
         {
            if(_loc2_.visible)
            {
               _loc2_.setPosition(700 - _loc1_ * 50,449);
               _loc1_++;
            }
         }
      }
      
      private function checkIsInTime(param1:int) : Boolean
      {
         var _loc2_:SpecialRewardData = this.getRewardDataById(param1);
         if(_loc2_ && _loc2_.isEnabled)
         {
            return true;
         }
         return false;
      }
      
      public function pushMovieClip(param1:MovieClip, param2:int) : void
      {
         if(!this.m_tipMcArr[param2])
         {
            this.m_tipMcArr[param2] = new Vector.<SpecialRewardItem>();
         }
         var _loc3_:Vector.<SpecialRewardItem> = this.m_tipMcArr[param2];
         var _loc4_:SpecialRewardItem = new SpecialRewardItem(param1,param2);
         _loc3_.push(_loc4_);
         _loc4_.updateCount(int(this.m_hasSpecialRewardArr[param2]));
      }
      
      public function pushNewMovieClip(param1:MovieClip, param2:int) : void
      {
         if(!this.m_newMcArr[param2])
         {
            this.m_newMcArr[param2] = new Vector.<SpecialRewardMcItem>();
         }
         var _loc3_:Vector.<SpecialRewardMcItem> = this.m_newMcArr[param2];
         var _loc4_:SpecialRewardMcItem = new SpecialRewardMcItem(param1,param2);
         _loc3_.push(_loc4_);
         if(int(this.m_hasSpecialRewardArr[param2]) > 0)
         {
            _loc4_.visible = true;
         }
         else
         {
            _loc4_.visible = false;
         }
      }
      
      public function updateCount(param1:int, param2:int, param3:int = 0, param4:int = 0) : void
      {
         var _loc7_:Vector.<SpecialRewardItem> = undefined;
         var _loc6_:Vector.<SpecialRewardMcItem> = undefined;
         if(param2 > 99)
         {
            param2 = 99;
         }
         if(!this.m_hasSpecialRewardArr[param1] || this.m_hasSpecialRewardArr[param1] != param2)
         {
            this.m_hasSpecialRewardArr[param1] = param2;
            if(this.m_tipMcArr[param1])
            {
               _loc7_ = this.m_tipMcArr[param1];
               for each(var _loc8_:SpecialRewardItem in _loc7_)
               {
                  _loc8_.updateCount(param2,param3,param4);
               }
            }
            if(this.m_newMcArr[param1])
            {
               _loc6_ = this.m_newMcArr[param1];
               for each(var _loc5_:SpecialRewardMcItem in _loc6_)
               {
                  if(int(this.m_hasSpecialRewardArr[param1]) > 0)
                  {
                     _loc5_.visible = true;
                  }
                  else
                  {
                     _loc5_.visible = false;
                  }
               }
            }
         }
      }
      
      public function openSpecialRewardPanel(param1:int) : void
      {
         if(GameData.me.maxSoulLevel >= 30)
         {
            if(!m_panelArr[param1])
            {
               m_panelArr[param1] = new SpecialRewardPanel(param1);
            }
            (m_panelArr[param1] as SpecialRewardPanel).show();
         }
      }
      
      public function getRewardDataById(param1:int) : SpecialRewardData
      {
         if(!m_rewardDataArr)
         {
            initRewardDataArr();
         }
         return m_rewardDataArr[param1];
      }
      
      private function initRewardDataArr() : void
      {
         var _loc3_:Object = null;
         var _loc2_:SpecialRewardData = null;
         if(!m_rewardDataArr)
         {
            m_rewardDataArr = [];
            m_rewardIndexArr = [];
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propCompensate");
            for each(var _loc1_:Object in _loc3_)
            {
               if(!(_loc1_ is String))
               {
                  _loc2_ = new SpecialRewardData(_loc1_);
                  m_rewardDataArr[_loc2_.id] = _loc2_;
                  m_rewardIndexArr.push(_loc2_.id);
               }
            }
         }
      }
      
      private function get rewardIndexArr() : Array
      {
         if(!m_rewardIndexArr)
         {
            initRewardDataArr();
         }
         return m_rewardIndexArr;
      }
      
      private function openBagGiftRewardPanel(param1:String) : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            return;
         }
         if(!m_bagGift.hasOwnProperty(param1))
         {
            m_bagGift[param1] = new BagGiftPanel(param1);
         }
         (m_bagGift[param1] as BagGiftPanel).show();
      }
      
      public function set bagGiftData(param1:Object) : void
      {
         m_objBagGift = param1;
         if(m_objBagGift != null)
         {
            for(var _loc2_:String in m_objBagGift)
            {
               openBagGiftRewardPanel(_loc2_);
            }
         }
      }
      
      public function get bagGiftData() : Object
      {
         return m_objBagGift;
      }
      
      public function getSpecialRewardCount(param1:int) : int
      {
         return this.m_hasSpecialRewardArr[param1];
      }
   }
}

