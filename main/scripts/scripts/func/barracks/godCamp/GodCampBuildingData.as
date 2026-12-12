package func.barracks.godCamp
{
   import data.GameData;
   import data.friendData.ReceiveChatMsgData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import func.barracks.data.GodCampMemberData;
   import func.kingdom.data.AbsBuildingData;
   
   public class GodCampBuildingData extends AbsBuildingData
   {
      
      private var m_godCampOpResultVec:Vector.<GodCampOpResult>;
      
      private var m_generalMemberData:GodCampMemberData;
      
      private var m_externalNotice:String = "";
      
      private var m_internalNotice:String = "";
      
      private var m_createTime:int;
      
      private var m_generalId:int;
      
      private var m_resDic:Dictionary;
      
      private var m_campInfo:Dictionary;
      
      private var m_godcampId:int;
      
      private var m_myMemberData:GodCampMemberData;
      
      private var m_memberPlayerVec:Vector.<GodCampMemberData>;
      
      private var m_applicantPlayerVec:Vector.<GodCampMemberData>;
      
      private var m_recommendItemVec:Vector.<GodCampRecommendItem>;
      
      private var m_applicantGodCampId:int = 0;
      
      private var m_chatVec:Vector.<ReceiveChatMsgData>;
      
      private var m_memberNum:int = 0;
      
      private var m_campName:String = "";
      
      private var m_storageDic:Dictionary;
      
      private var m_isOpen:int;
      
      private var m_missionDataDic:Dictionary;
      
      private var m_godcampReportBtn:MovieClip;
      
      private var m_currentOpResult:GodCampOpResult;
      
      private var m_memberPlayerDic:Dictionary = new Dictionary();
      
      private var m_missionRefreshDeadline:int;
      
      private var m_missionRefreshTimes:int;
      
      private var m_missionList:Array = [];
      
      private var m_godCampName:String = "";
      
      private var m_applicantGodCampIdArr:Array = [];
      
      private var m_currentSearchItem:GodCampRecommendItem;
      
      private var m_dismissTime:int;
      
      public function GodCampBuildingData()
      {
         super();
         m_buildingId = 8;
      }
      
      public function get dismissTime() : int
      {
         return m_dismissTime;
      }
      
      public function set dismissTime(param1:int) : void
      {
         m_dismissTime = param1;
      }
      
      public function set missionList(param1:Array) : void
      {
         m_missionList = param1;
      }
      
      public function get missionDataDic() : Dictionary
      {
         return m_missionDataDic;
      }
      
      public function set missionDataDic(param1:Dictionary) : void
      {
         m_missionDataDic = param1;
      }
      
      public function get missionList() : Array
      {
         return m_missionList;
      }
      
      public function get generalMemberData() : GodCampMemberData
      {
         return m_generalMemberData;
      }
      
      public function set generalMemberData(param1:GodCampMemberData) : void
      {
         m_generalMemberData = param1;
      }
      
      public function get currentSearchItem() : GodCampRecommendItem
      {
         return m_currentSearchItem;
      }
      
      public function set currentSearchItem(param1:GodCampRecommendItem) : void
      {
         m_currentSearchItem = param1;
      }
      
      public function set applicantGodCampIdArr(param1:Array) : void
      {
         m_applicantGodCampIdArr = param1;
      }
      
      public function get applicantGodCampIdArr() : Array
      {
         return m_applicantGodCampIdArr;
      }
      
      public function get godCampOpResultVec() : Vector.<GodCampOpResult>
      {
         if(m_godCampOpResultVec == null)
         {
            m_godCampOpResultVec = new Vector.<GodCampOpResult>();
         }
         return m_godCampOpResultVec;
      }
      
      public function get applicantPlayerVec() : Vector.<GodCampMemberData>
      {
         if(m_applicantPlayerVec == null)
         {
            m_applicantPlayerVec = new Vector.<GodCampMemberData>();
         }
         return m_applicantPlayerVec;
      }
      
      public function get internalNotice() : String
      {
         return m_internalNotice;
      }
      
      public function set internalNotice(param1:String) : void
      {
         m_internalNotice = param1;
      }
      
      public function get externalNotice() : String
      {
         return m_externalNotice;
      }
      
      public function set externalNotice(param1:String) : void
      {
         m_externalNotice = param1;
      }
      
      public function get generalId() : int
      {
         return m_generalId;
      }
      
      public function set generalId(param1:int) : void
      {
         m_generalId = param1;
      }
      
      public function get createTime() : int
      {
         return m_createTime;
      }
      
      public function set createTime(param1:int) : void
      {
         m_createTime = param1;
      }
      
      public function get godCampName() : String
      {
         return m_godCampName;
      }
      
      public function set godCampName(param1:String) : void
      {
         m_godCampName = param1;
      }
      
      public function get missionRefreshTimes() : int
      {
         return m_missionRefreshTimes;
      }
      
      public function set missionRefreshTimes(param1:int) : void
      {
         m_missionRefreshTimes = param1;
      }
      
      public function get missionRefreshDeadline() : int
      {
         return m_missionRefreshDeadline;
      }
      
      public function set missionRefreshDeadline(param1:int) : void
      {
         m_missionRefreshDeadline = param1;
      }
      
      public function get resDic() : Dictionary
      {
         if(m_resDic == null)
         {
            m_resDic = new Dictionary();
            m_resDic[36] = 0;
            m_resDic[34] = 0;
            m_resDic[33] = 0;
         }
         return m_resDic;
      }
      
      public function get campInfo() : Dictionary
      {
         if(m_campInfo == null)
         {
            m_campInfo = new Dictionary();
            campInfo[1] = 1;
            campInfo[3] = 0;
         }
         return m_campInfo;
      }
      
      public function get applicantGodCampId() : int
      {
         return m_applicantGodCampId;
      }
      
      public function set applicantGodCampId(param1:int) : void
      {
         m_applicantGodCampId = param1;
      }
      
      public function get godcampId() : int
      {
         return m_godcampId;
      }
      
      public function set godcampId(param1:int) : void
      {
         m_godcampId = param1;
      }
      
      public function get myMemberData() : GodCampMemberData
      {
         return getMemberData(GameData.me.id);
      }
      
      public function get isOpen() : int
      {
         return m_isOpen;
      }
      
      public function set isOpen(param1:int) : void
      {
         m_isOpen = param1;
      }
      
      public function pushOpResult(param1:GodCampOpResult) : void
      {
         m_currentOpResult = param1;
         godCampOpResultVec.push(param1);
         GodCampControl.getInstance().pushOpResult(param1);
      }
      
      public function get memberPlayerVec() : Vector.<GodCampMemberData>
      {
         if(m_memberPlayerVec == null)
         {
            m_memberPlayerVec = new Vector.<GodCampMemberData>();
         }
         return m_memberPlayerVec;
      }
      
      public function clearMemberPlayer() : void
      {
         var _loc1_:GodCampMemberData = null;
         var _loc3_:GodCampMemberData = null;
         while(memberPlayerVec.length > 0)
         {
            _loc3_ = memberPlayerVec.pop();
            if(_loc3_.playerData.id == GameData.me.id)
            {
               _loc1_ = _loc3_;
            }
         }
         if(_loc1_)
         {
            memberPlayerVec.push(_loc1_);
         }
         for(var _loc2_ in m_memberPlayerDic)
         {
            if(_loc2_ != GameData.me.id)
            {
               delete m_memberPlayerDic[_loc2_];
            }
         }
      }
      
      public function getMemberData(param1:int, param2:Boolean = true) : GodCampMemberData
      {
         if(m_memberPlayerDic[param1] == null)
         {
            if(param2 == false)
            {
               return new GodCampMemberData();
            }
            m_memberPlayerDic[param1] = new GodCampMemberData();
            if(param1 == GameData.me.id)
            {
               m_memberPlayerDic[param1].playerData = GameData.me;
            }
            memberPlayerVec.push(m_memberPlayerDic[param1]);
         }
         return m_memberPlayerDic[param1] as GodCampMemberData;
      }
      
      public function get recommendItemVec() : Vector.<GodCampRecommendItem>
      {
         if(m_recommendItemVec == null)
         {
            m_recommendItemVec = new Vector.<GodCampRecommendItem>();
         }
         return m_recommendItemVec;
      }
      
      public function setStorage(param1:int, param2:int) : void
      {
         if(m_storageDic == null)
         {
            m_storageDic = new Dictionary();
         }
         m_storageDic[param1] = param2;
      }
      
      public function clearRecommendItem() : void
      {
         while(recommendItemVec.length > 0)
         {
            recommendItemVec.pop();
         }
      }
      
      public function pushRecommendItem(param1:GodCampRecommendItem) : void
      {
         recommendItemVec.push(param1);
      }
      
      public function get chatVec() : Vector.<ReceiveChatMsgData>
      {
         if(m_chatVec == null)
         {
            m_chatVec = new Vector.<ReceiveChatMsgData>();
         }
         return m_chatVec;
      }
      
      public function pushChatMsg(param1:ReceiveChatMsgData) : void
      {
         if(m_chatVec == null)
         {
            m_chatVec = new Vector.<ReceiveChatMsgData>();
         }
         m_chatVec.push(param1);
         if(m_chatVec.length > 20)
         {
            m_chatVec.splice(0,1);
         }
      }
      
      public function clearMissionList() : void
      {
         while(m_missionList.length > 0)
         {
            m_missionList.pop();
         }
      }
      
      public function pushMissionId(param1:int) : void
      {
         m_missionList.push(param1);
      }
      
      public function clearApplicantPlayerVec() : void
      {
         while(applicantPlayerVec.length > 0)
         {
            applicantPlayerVec.pop();
         }
      }
      
      public function getRes(param1:int) : int
      {
         if(resDic[param1] != null)
         {
            return resDic[param1];
         }
         return 0;
      }
   }
}

