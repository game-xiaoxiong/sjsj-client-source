package func.barracks.invite
{
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.protocal.GodCampSend;
   
   public class BarracksInviteModule
   {
      
      public static const REFRESH_ALL:int = 0;
      
      public static const REFRESH_INVITE:int = 1;
      
      public static const REFRESH_LIST:int = 2;
      
      public static const REFRESH_REFRESH_TIME:int = 3;
      
      private static var m_instance:BarracksInviteModule;
      
      private var m_panel:BarracksInvitePanel;
      
      private var m_hasRequest:Boolean = false;
      
      private var m_inviteArr:Array;
      
      private var m_inviteCount:int;
      
      public function BarracksInviteModule()
      {
         super();
         if(m_instance)
         {
            throw Error("BarracksInviteModule是单例");
         }
      }
      
      public static function getInstance() : BarracksInviteModule
      {
         if(!m_instance)
         {
            m_instance = new BarracksInviteModule();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!this.m_hasRequest)
         {
            this.m_hasRequest = true;
            this.requestPlayerList();
         }
         m_panel = GodCampControl.getInstance().getGodCampPanel("Recruit") as BarracksInvitePanel;
         m_panel.show();
      }
      
      public function refresh(param1:int = 0) : void
      {
         m_panel = GodCampControl.getInstance().getGodCampPanel("Recruit") as BarracksInvitePanel;
         m_panel.refreshType = param1;
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function requestEnterTeam(param1:int, param2:String = "", param3:int = 1) : void
      {
         GodCampSend.askForBarracks(2,param1,param2,param3);
      }
      
      public function requestIntoTeam(param1:int, param2:String = "", param3:int = 1) : void
      {
         GodCampSend.askForBarracks(1,param1,param2,param3);
      }
      
      public function answerEnterTeam(param1:int, param2:String = "", param3:Boolean = true, param4:int = 1, param5:int = 0) : void
      {
         var _loc6_:int = 0;
         if(param3)
         {
            _loc6_ = 0;
         }
         else
         {
            _loc6_ = 1;
         }
         GodCampSend.answerForBarracks(2,param1,param2,_loc6_,param4,param5);
         this.removeInvite(param1);
      }
      
      public function answerIntoTeam(param1:int, param2:String = "", param3:Boolean = true, param4:int = 1) : void
      {
         var _loc5_:int = 0;
         if(param3)
         {
            _loc5_ = 0;
         }
         else
         {
            _loc5_ = 1;
         }
         var _loc6_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.godCampId;
         GodCampSend.answerForBarracks(1,param1,param2,_loc5_,param4,_loc6_);
         this.removeInvite(param1);
      }
      
      public function addInvite(param1:int) : void
      {
         if(!this.m_inviteArr)
         {
            this.m_inviteArr = [];
         }
         if(!this.m_inviteArr[param1])
         {
            this.m_inviteArr[param1] = true;
            this.m_inviteCount++;
            return;
         }
      }
      
      public function removeInvite(param1:int) : void
      {
         if(!this.m_inviteArr)
         {
            return;
         }
         if(this.m_inviteArr[param1])
         {
            this.m_inviteArr[param1] = false;
            this.m_inviteCount--;
            return;
         }
      }
      
      public function get inviteCount() : int
      {
         return this.m_inviteCount;
      }
      
      public function requestPlayerList() : void
      {
         GodCampSend.requestBarracksRecruit();
      }
   }
}

