package cookie
{
   import cfg.staticCFG;
   import flash.events.EventDispatcher;
   
   public class CacheData extends EventDispatcher
   {
      
      private static var m_instance:CacheData;
      
      public static const LocalVersion:String = "LocalVersion";
      
      private static const SelectServerEff:String = "SelectServerEff";
      
      public static const SoulGamesMovie:String = "SoulGamesMovie";
      
      public static const NewTowerMovie:String = "NewTowerMovie";
      
      public static const TanabataMovie:String = "TanabataMovie_2013";
      
      public static const ChuoChuoWoDialog:String = "ChuoChuoWoDialog";
      
      public static const KingdomAttackTime:String = "KingdomAttackTime";
      
      public static const LastDebugServer:String = "LastDebugServer";
      
      public static const ActivityStart:String = "CityDialog140508_Start";
      
      public static const ActivityEnd:String = "CityDialog130928_End";
      
      public static const KillGhostCutTreeTip:String = "KillGhostCutTree";
      
      public static const PKPoster:String = "PKPoster131023";
      
      public static const TUJIAN:String = "TUJIAN";
      
      public static const HandBook:String = "HandBook";
      
      public static const CloseSound:String = "CloseSound";
      
      public static const CloseSoundEff:String = "CloseSoundEff";
      
      public static const MusicSelect:String = "SelectMusic";
      
      public static const DragonMovie:String = "PhoenixMovie";
      
      public static const LastUserName:String = "LastUserName";
      
      public static const LastToken:String = "LastToken";
      
      public static const LastServer:String = "LastServer";
      
      public static const LastTime:String = "LastTime";
      
      public static const UnifyTalk:String = "UnifyTalk";
      
      public static const NOT_OPEN_GP_DISCOUNT:String = "NOT_OPEN_GP_DISCOUNT";
      
      public static const LuckyGPMsg:String = "LuckyGPMsg";
      
      public static const TenguStoryIndex:String = "TenguStory";
      
      public static const ShowMoon:String = "ShowMoon";
      
      public static const CatGuess:String = "CatGuess";
      
      public static const GHOST_ATTACK_NIGHT:String = "GHOST_ATTACK_NIGHT";
      
      public static const GHOST_ATTACK_DAY:String = "GHOST_ATTACK_DAY";
      
      public static const GHOST_PUMPKIN:String = "GHOST_PUMPKIN_NEW";
      
      public static const Activity2V2Start:String = "ACTIVITY_2V2_START";
      
      public static const YUANDANACTIVITYSTORY:String = "ACTIVITY_YUANDAN_STORY_CHILDREN";
      
      public static const AEASTART:String = "AEAS_TART_27";
      
      public static const CATCH_SEAL_TIME:String = "CATCH_SEAL_TIME";
      
      public static const EXPED_TREE_TASK:String = "EXPED_TREE_TASK_ANNIVERSARY2";
      
      public static const LOOK_BATTLE_STORY:String = "LOOK_BATTLE_STORY";
      
      public static const SEE_CHENGONG_STORY:String = "SEE_CHENGONG_STORY";
      
      public static const SEE_HEEL_STORY:String = "SEE_HEEL_STORY";
      
      public static const SEE_GOD_INSTRUCTION:String = "SEE_GOD_INSTRUCTION";
      
      public static const ADVENTURE_COMEBACK:String = "ADVENTURE_COMEBACK";
      
      public static const TOWER_COMEBACK:String = "TOWER_COMEBACK";
      
      public static const PKKING_ADJUST:String = "PKKING_ADJUST";
      
      public static const YECHA_ANNOUNCE:String = "YECHA_ANNOUNCE";
      
      public static const NEWSTORY:String = "NEWSTORY";
      
      public static const NEWSTORYARRAY:String = "NEWSTORYARRAY";
      
      public static const NEWSTORY_SHIGUANG:String = "NEWSTORY_SHIGUANG";
      
      public static const NEWSTORY_SIMAZHAO_FirstPage:String = "NEWSTORY_SIMAZHAO_FirstPage";
      
      public static const NEWSTORY_SIMAZHAO_FirstPageEND:String = "NEWSTORY_SIMAZHAO_FirstPageEND";
      
      public static const NEWSTORY_SIMAZHAO_SecondPage:String = "NEWSTORY_SIMAZHAO_SecondPage";
      
      public static const NEWSTORY_SIMAZHAO_SecondPageEND:String = "NEWSTORY_SIMAZHAO_SecondPageEND";
      
      public static const NEWSTORY_SIMAZHAO_ThirdPage:String = "NEWSTORY_SIMAZHAO_ThirdPage";
      
      public static const NEWSTORY_SIMAZHAO_ThirdPageEND:String = "NEWSTORY_SIMAZHAO_ThirdPageEND";
      
      public static const NEWSTORY_BULIANSHI_FirstPage:String = "NEWSTORY_BULIANSHI_FirstPage";
      
      public static const NEWSTORY_BULIANSHI_SelectChemistShop:String = "NEWSTORY_BULIANSHI_SelectChemistShop";
      
      public static const NEWSTORY_BULIANSHI_SelectToOutSide:String = "NEWSTORY_BULIANSHI_SelectToOutSide";
      
      public static const NEWSTORY_BULIANSHI_FinalEnd:String = "NEWSTORY_BULIANSHI_FinalEnd";
      
      public static const NEWSTORY_MEDICNECOMPLETE:String = "NEWSTORY_MEDICNECOMPLETE";
      
      public static const NEWSTORY_GUANYU_STORY01:String = "NEWSTORY_GUANYU_STORY01";
      
      public static const NEWSTORY_GUANYU_STORY02:String = "NEWSTORY_GUANYU_STORY02";
      
      public static const NEWSTORY_GUANYU_STORY03:String = "NEWSTORY_GUANYU_STORY03";
      
      public static const NEWSTORY_GUANYU_STORY04:String = "NEWSTORY_GUANYU_STORY04";
      
      public static const NEWSTORY_GUANYU_STORY05:String = "NEWSTORY_GUANYU_STORY05";
      
      public static const NEWSTORY_GUANYU_STORY06:String = "NEWSTORY_GUANYU_STORY06";
      
      public static const NEWSTORY_DENGAI_OPEN:String = "NEWSTORY_DENGAI_OPEN";
      
      public static const NEWSTORY_DENGAI_END:String = "NEWSTORY_DENGAI_END";
      
      public static const NEWSTORY_ZUOCI_OPEN:String = "NEWSTORY_ZUOCI_OPEN";
      
      public static const NEWSTORY_13HOURS:String = " NEWSTORY_13HOURS";
      
      public static const FAIRRACETIPS:String = "FAIRRACETIPS";
      
      private static const KingdomTowerEventId:String = "KingdomTowerEventId";
      
      private var m_data:Object;
      
      private var m_dataLong:Object;
      
      private var m_userData:Object;
      
      private var m_hasInitData:Boolean = false;
      
      private var m_content:Array;
      
      public function CacheData()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : CacheData
      {
         if(!m_instance)
         {
            m_instance = new CacheData();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_data = GameCacheManage.getInstance().readData();
         this.m_dataLong = GameCacheManage.getInstance().readDataLong();
      }
      
      public function initData() : void
      {
         if(this.m_hasInitData)
         {
            return;
         }
         if(Boolean(this.m_data[staticCFG.userName]))
         {
            this.m_userData = this.m_data[staticCFG.userName];
         }
         else
         {
            this.m_userData = new Object();
            this.m_data[staticCFG.userName] = this.m_userData;
         }
         this.m_hasInitData = true;
      }
      
      public function getObject() : Object
      {
         return this.m_data;
      }
      
      public function getLongObject() : Object
      {
         return this.m_dataLong;
      }
      
      public function get localVersion() : int
      {
         if(Boolean(this.m_data[LocalVersion]))
         {
            return int(this.m_data[LocalVersion]);
         }
         return 1;
      }
      
      public function set localVersion(param1:int) : void
      {
         this.m_data[LocalVersion] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get soulGamesMovieState() : int
      {
         if(Boolean(this.m_userData[SoulGamesMovie]))
         {
            return int(this.m_userData[SoulGamesMovie]);
         }
         return 0;
      }
      
      public function set soulGamesMovieState(param1:int) : void
      {
         this.m_userData[SoulGamesMovie] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get activityEnd() : int
      {
         if(Boolean(this.m_userData[ActivityEnd]))
         {
            return int(this.m_userData[ActivityEnd]);
         }
         return 0;
      }
      
      public function set activityEnd(param1:int) : void
      {
         this.m_userData[ActivityEnd] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get tenguStoryIndex() : int
      {
         if(Boolean(this.m_userData[TenguStoryIndex]))
         {
            return int(this.m_userData[TenguStoryIndex]);
         }
         return 0;
      }
      
      public function setUserCache(param1:String, param2:int) : void
      {
         this.m_userData[param1] = param2;
         GameCacheManage.getInstance().save();
      }
      
      public function getUserCache(param1:String) : int
      {
         if(Boolean(this.m_userData[param1]))
         {
            return int(this.m_userData[param1]);
         }
         return 0;
      }
      
      public function set tenguStoryIndex(param1:int) : void
      {
         this.m_userData[TenguStoryIndex] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function set luckyGPMsg(param1:int) : void
      {
         this.m_userData[LuckyGPMsg] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get luckyGPMsg() : int
      {
         if(Boolean(this.m_userData[LuckyGPMsg]))
         {
            return int(this.m_userData[LuckyGPMsg]);
         }
         return 0;
      }
      
      public function get catGuess() : int
      {
         if(Boolean(this.m_userData[CatGuess]))
         {
            return int(this.m_userData[CatGuess]);
         }
         return 0;
      }
      
      public function set catGuess(param1:int) : void
      {
         this.m_userData[CatGuess] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get newTowerMovie() : int
      {
         if(Boolean(this.m_userData[NewTowerMovie]))
         {
            return int(this.m_userData[NewTowerMovie]);
         }
         return 0;
      }
      
      public function set newTowerMovie(param1:int) : void
      {
         this.m_userData[NewTowerMovie] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get chuoChuoWoDialog() : int
      {
         if(Boolean(this.m_userData[ChuoChuoWoDialog]))
         {
            return int(this.m_userData[ChuoChuoWoDialog]);
         }
         return 0;
      }
      
      public function set chuoChuoWoDialog(param1:int) : void
      {
         this.m_userData[ChuoChuoWoDialog] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get kingdomTowerEventId() : int
      {
         if(Boolean(this.m_userData[KingdomTowerEventId]))
         {
            return int(this.m_userData[KingdomTowerEventId]);
         }
         return 0;
      }
      
      public function set kingdomTowerEventId(param1:int) : void
      {
         this.m_userData[KingdomTowerEventId] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get kingdomAttackTime() : int
      {
         if(Boolean(this.m_userData[KingdomAttackTime]))
         {
            return int(this.m_userData[KingdomAttackTime]);
         }
         return 0;
      }
      
      public function set kingdomAttackTime(param1:int) : void
      {
         this.m_userData[KingdomAttackTime] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get lastDebugServer() : int
      {
         if(Boolean(this.m_data[LastDebugServer]))
         {
            return int(this.m_data[LastDebugServer]);
         }
         return 1;
      }
      
      public function set lastDebugServer(param1:int) : void
      {
         this.m_data[LastDebugServer] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get activityStart() : int
      {
         if(Boolean(this.m_userData[ActivityStart]))
         {
            return int(this.m_userData[ActivityStart]);
         }
         return 0;
      }
      
      public function set activityStart(param1:int) : void
      {
         this.m_userData[ActivityStart] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get yuanDanActivityStory() : int
      {
         if(Boolean(this.m_userData[YUANDANACTIVITYSTORY]))
         {
            return int(this.m_userData[YUANDANACTIVITYSTORY]);
         }
         return 0;
      }
      
      public function set yuanDanActivityStory(param1:int) : void
      {
         this.m_userData[YUANDANACTIVITYSTORY] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get activity2V2Start() : int
      {
         if(Boolean(this.m_userData[Activity2V2Start]))
         {
            return int(this.m_userData[Activity2V2Start]);
         }
         return 0;
      }
      
      public function set activity2V2Start(param1:int) : void
      {
         this.m_userData[Activity2V2Start] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get killGhostCutTreeTip() : int
      {
         if(Boolean(this.m_userData[KillGhostCutTreeTip]))
         {
            return int(this.m_userData[KillGhostCutTreeTip]);
         }
         return 0;
      }
      
      public function set killGhostCutTreeTip(param1:int) : void
      {
         this.m_userData[KillGhostCutTreeTip] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get TanabataMovieState() : int
      {
         if(Boolean(this.m_userData[TanabataMovie]))
         {
            return int(this.m_userData[TanabataMovie]);
         }
         return 0;
      }
      
      public function set TanabataMovieState(param1:int) : void
      {
         this.m_userData[TanabataMovie] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get UnifyTalkState() : int
      {
         if(Boolean(this.m_userData[UnifyTalk]))
         {
            return int(this.m_userData[UnifyTalk]);
         }
         return 0;
      }
      
      public function set UnifyTalkState(param1:int) : void
      {
         this.m_userData[UnifyTalk] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get PKPosterDate() : int
      {
         if(Boolean(this.m_userData[PKPoster]))
         {
            return int(this.m_userData[PKPoster]);
         }
         return 0;
      }
      
      public function set PKPosterDate(param1:int) : void
      {
         this.m_userData[PKPoster] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get MovieHasPlayed() : Boolean
      {
         if(Boolean(this.m_userData[DragonMovie]))
         {
            return Boolean(this.m_userData[DragonMovie]);
         }
         return false;
      }
      
      public function set MovieHasPlayed(param1:Boolean) : void
      {
         this.m_userData[DragonMovie] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get CloseSoundState() : Boolean
      {
         if(Boolean(this.m_userData[CloseSound]))
         {
            return Boolean(this.m_userData[CloseSound]);
         }
         return false;
      }
      
      public function set CloseSoundState(param1:Boolean) : void
      {
         this.m_userData[CloseSound] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get CloseSoundEffState() : Boolean
      {
         if(Boolean(this.m_userData[CloseSoundEff]))
         {
            return Boolean(this.m_userData[CloseSoundEff]);
         }
         return false;
      }
      
      public function set CloseSoundEffState(param1:Boolean) : void
      {
         this.m_userData[CloseSoundEff] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get MusicSelectState() : Boolean
      {
         if(Boolean(this.m_userData[MusicSelect]))
         {
            return Boolean(this.m_userData[MusicSelect]);
         }
         return false;
      }
      
      public function set MusicSelectState(param1:Boolean) : void
      {
         this.m_userData[MusicSelect] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function set notOpenGPDiscount(param1:int) : void
      {
         this.m_userData[NOT_OPEN_GP_DISCOUNT] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get notOpenGPDiscount() : int
      {
         if(Boolean(this.m_userData[NOT_OPEN_GP_DISCOUNT]))
         {
            return int(this.m_userData[NOT_OPEN_GP_DISCOUNT]);
         }
         return 0;
      }
      
      public function set hasShowMoon(param1:Boolean) : void
      {
         this.m_userData[ShowMoon] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get hasShowMoon() : Boolean
      {
         if(Boolean(this.m_userData[ShowMoon]))
         {
            return Boolean(this.m_userData[ShowMoon]);
         }
         return false;
      }
      
      public function getCache(param1:String) : Object
      {
         if(Boolean(this.m_userData[param1]))
         {
            return this.m_userData[param1];
         }
         return 0;
      }
      
      public function setCache(param1:String, param2:Object) : void
      {
         this.m_userData[param1] = param2;
         GameCacheManage.getInstance().save();
      }
      
      public function getCacheNewStory(param1:String) : Object
      {
         if(Boolean(this.m_userData[param1]))
         {
            return this.m_userData[param1];
         }
         return [];
      }
      
      public function setCacheNewStory(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         this.m_content = [];
         if(Boolean(this.m_userData[param1]))
         {
            this.m_content = this.m_userData[param1];
         }
         var _loc4_:int = 0;
         while(_loc4_ < this.m_content.length)
         {
            if(this.m_content[_loc4_] == param2)
            {
               _loc3_ = false;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            this.m_content.push(param2);
            this.m_userData[param1] = this.m_content;
            GameCacheManage.getInstance().save();
         }
      }
      
      public function cacheLastReloginInfo(param1:String, param2:String, param3:int, param4:int) : void
      {
      }
      
      public function getLastReloginInfo() : void
      {
         this.m_data[LastUserName];
      }
      
      public function clearAllCache() : void
      {
         this.m_userData = null;
         this.m_hasInitData = false;
         this.m_userData = new Object();
         GameCacheManage.getInstance().save();
      }
      
      public function set ghostpumpkin(param1:int) : void
      {
         this.m_userData[GHOST_PUMPKIN] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get ghostpumpkin() : int
      {
         if(Boolean(this.m_userData[GHOST_PUMPKIN]))
         {
            return int(this.m_userData[GHOST_PUMPKIN]);
         }
         return 0;
      }
      
      public function get seaStart() : int
      {
         if(Boolean(this.m_userData[AEASTART]))
         {
            return int(this.m_userData[AEASTART]);
         }
         return 0;
      }
      
      public function set seaStart(param1:int) : void
      {
         this.m_userData[AEASTART] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get catchSealTime() : int
      {
         if(Boolean(this.m_userData[CATCH_SEAL_TIME]))
         {
            return int(this.m_userData[CATCH_SEAL_TIME]);
         }
         return 0;
      }
      
      public function set catchSealTime(param1:int) : void
      {
         this.m_userData[CATCH_SEAL_TIME] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get catchLookBattleStory() : int
      {
         if(Boolean(this.m_userData[LOOK_BATTLE_STORY]))
         {
            return int(this.m_userData[LOOK_BATTLE_STORY]);
         }
         return 0;
      }
      
      public function checkLookBattleStory(param1:int) : int
      {
         var _loc2_:Array = [];
         if(_loc2_.indexOf(param1) >= 0)
         {
            return 1;
         }
         if(param1 >= 500005 && param1 <= 500016 || param1 >= 510021 && param1 <= 510032)
         {
            return 1;
         }
         return this.catchLookBattleStory;
      }
      
      public function set catchLookBattleStory(param1:int) : void
      {
         this.m_userData[LOOK_BATTLE_STORY] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get seeChenGongStory() : int
      {
         if(Boolean(this.m_userData[SEE_CHENGONG_STORY]))
         {
            return int(this.m_userData[SEE_CHENGONG_STORY]);
         }
         return 0;
      }
      
      public function set seeChenGongStory(param1:int) : void
      {
         this.m_userData[SEE_CHENGONG_STORY] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get seeHellStory() : int
      {
         if(Boolean(this.m_userData[SEE_HEEL_STORY]))
         {
            return int(this.m_userData[SEE_HEEL_STORY]);
         }
         return 0;
      }
      
      public function set seeHellStory(param1:int) : void
      {
         this.m_userData[SEE_HEEL_STORY] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get seeGodInstruction() : int
      {
         if(Boolean(this.m_userData[SEE_GOD_INSTRUCTION]))
         {
            return int(this.m_userData[SEE_GOD_INSTRUCTION]);
         }
         return 0;
      }
      
      public function set seeGodInstruction(param1:int) : void
      {
         this.m_userData[SEE_GOD_INSTRUCTION] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get seeFairRaceTips() : int
      {
         if(Boolean(this.m_userData[FAIRRACETIPS]))
         {
            return int(this.m_userData[FAIRRACETIPS]);
         }
         return 0;
      }
      
      public function set seeFairRaceTips(param1:int) : void
      {
         this.m_userData[FAIRRACETIPS] = param1;
         GameCacheManage.getInstance().save();
      }
      
      public function get SelectServerEffState() : Boolean
      {
         if(Boolean(this.m_dataLong[SelectServerEff]))
         {
            return Boolean(this.m_dataLong[SelectServerEff]);
         }
         return false;
      }
      
      public function set SelectServerEffState(param1:Boolean) : void
      {
         this.m_dataLong[SelectServerEff] = param1;
         GameCacheManage.getInstance().saveLong();
      }
   }
}

