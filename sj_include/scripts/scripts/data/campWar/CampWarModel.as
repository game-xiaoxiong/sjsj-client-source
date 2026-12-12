package data.campWar
{
   public class CampWarModel
   {
      
      public static var m_instance:CampWarModel;
      
      private static var m_zhanqi:Array;
      
      private static var m_rewardZhanQi:Array;
      
      private static var m_campInfo:Array;
      
      private static var m_shuArr:Array;
      
      private static var m_weiArr:Array;
      
      private static var m_wuArr:Array;
      
      private static var m_qunArr:Array;
      
      private static var m_playerArr:Array;
      
      private static var m_drumArr:Array;
      
      private static var m_todayResult:TodayResult;
      
      private static var m_warDrumData:WarDrumData;
      
      private var m_nowReuslt:int;
      
      private var m_allReuslt:int;
      
      private var m_campNum:int;
      
      private var m_campNum_Quasi:int;
      
      private var m_match:int;
      
      private var m_reward:int;
      
      private var m_changCamp:Boolean;
      
      private var m_pkResult:int;
      
      private var m_diaResult:int;
      
      private var m_goResult:int;
      
      private var m_drumState:int;
      
      private var m_rewarState:int;
      
      public var playerWinner:int;
      
      public var pk3Reward:int;
      
      public var pk30Reward:int;
      
      public var pk100Reward:int;
      
      public var integralReward:int;
      
      public var campReward:int;
      
      public function CampWarModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : CampWarModel
      {
         if(!m_instance)
         {
            m_instance = new CampWarModel();
            m_zhanqi = new Array();
            m_campInfo = new Array();
            m_shuArr = new Array();
            m_weiArr = new Array();
            m_wuArr = new Array();
            m_qunArr = new Array();
            m_playerArr = new Array();
            m_drumArr = new Array();
            m_todayResult = new TodayResult();
            m_warDrumData = new WarDrumData();
            m_rewardZhanQi = new Array();
         }
         return m_instance;
      }
      
      public function get nowReuslt() : int
      {
         return this.m_nowReuslt;
      }
      
      public function set nowReuslt(param1:int) : void
      {
         this.m_nowReuslt = param1;
      }
      
      public function get allReuslt() : int
      {
         return this.m_allReuslt;
      }
      
      public function set allReuslt(param1:int) : void
      {
         this.m_allReuslt = param1;
      }
      
      public function get campNum() : int
      {
         return this.m_campNum;
      }
      
      public function set campNum(param1:int) : void
      {
         this.m_campNum = param1;
      }
      
      public function get reward() : int
      {
         return this.m_reward;
      }
      
      public function set reward(param1:int) : void
      {
         this.m_reward = param1;
      }
      
      public function get zhanqi() : Array
      {
         return m_zhanqi;
      }
      
      public function get rewardZhanQi() : Array
      {
         return m_rewardZhanQi;
      }
      
      public function get shuArr() : Array
      {
         return m_shuArr;
      }
      
      public function get weiArr() : Array
      {
         return m_weiArr;
      }
      
      public function get wuArr() : Array
      {
         return m_wuArr;
      }
      
      public function get qunArr() : Array
      {
         return m_qunArr;
      }
      
      public function get drumArr() : Array
      {
         return m_drumArr;
      }
      
      public function get campInfo() : Array
      {
         return m_campInfo;
      }
      
      public function get playerArr() : Array
      {
         return m_playerArr;
      }
      
      public function set playerArr(param1:Array) : void
      {
         m_playerArr = param1;
      }
      
      public function set match(param1:int) : void
      {
         this.m_match = param1;
      }
      
      public function get match() : int
      {
         return this.m_match;
      }
      
      public function set campNumQuasi(param1:int) : void
      {
         this.m_campNum_Quasi = param1;
      }
      
      public function get campNumQuasi() : int
      {
         return this.m_campNum_Quasi;
      }
      
      public function set changCamp(param1:Boolean) : void
      {
         this.m_changCamp = param1;
      }
      
      public function get changCamp() : Boolean
      {
         return this.m_changCamp;
      }
      
      public function set pkResult(param1:int) : void
      {
         this.m_pkResult = param1;
      }
      
      public function get pkResult() : int
      {
         return this.m_pkResult;
      }
      
      public function set drumState(param1:int) : void
      {
         this.m_drumState = param1;
      }
      
      public function get drumState() : int
      {
         return this.m_drumState;
      }
      
      public function set rewarState(param1:int) : void
      {
         this.m_rewarState = param1;
      }
      
      public function get rewarState() : int
      {
         return this.m_rewarState;
      }
      
      public function set diaResult(param1:int) : void
      {
         this.m_diaResult = param1;
      }
      
      public function get diaResult() : int
      {
         return this.m_diaResult;
      }
      
      public function get todayResult() : TodayResult
      {
         return m_todayResult;
      }
      
      public function get warDrumData() : WarDrumData
      {
         return m_warDrumData;
      }
      
      public function set goResult(param1:int) : void
      {
         this.m_goResult = param1;
      }
      
      public function get goResult() : int
      {
         return this.m_goResult;
      }
   }
}

