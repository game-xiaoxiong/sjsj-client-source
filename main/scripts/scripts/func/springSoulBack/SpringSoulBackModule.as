package func.springSoulBack
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import net.protocol.vip.Send;
   import ui.activity.PromptMsgCanCallBack;
   
   public class SpringSoulBackModule
   {
      
      private static var g_instance:SpringSoulBackModule;
      
      public var myVoteList:Array = [];
      
      public var voteList:Array = [];
      
      private var m_questionButton:SimpleButton;
      
      private var m_panel:SpringSoulBackPanel;
      
      private const REWARD_LIST:Array = [[83,500],[12037,3],[12076,3]];
      
      private var m_status:int;
      
      public function SpringSoulBackModule()
      {
         super();
      }
      
      public static function getInstance() : SpringSoulBackModule
      {
         if(!g_instance)
         {
            g_instance = new SpringSoulBackModule();
         }
         return g_instance;
      }
      
      public function openPanel() : void
      {
         m_questionButton = null;
         if(!m_panel)
         {
            m_panel = new SpringSoulBackPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         Send.requestSpringBackData();
      }
      
      public function closePanelAfterSubmit() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refresh();
         }
      }
      
      public function checkSoulVoted(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         if(this.myVoteList && this.myVoteList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.myVoteList.length)
            {
               if(param1 == this.myVoteList[_loc2_])
               {
                  return true;
               }
               _loc2_++;
            }
         }
         return false;
      }
      
      public function showButton() : void
      {
         if(!m_questionButton)
         {
            m_questionButton = Global.g_ResourcesManager.getResForDisObj("Fla_SpringQuestion_Btn") as SimpleButton;
         }
      }
      
      private function btnClickedHandler() : void
      {
         m_questionButton = null;
         if(m_status == 1)
         {
            this.showReward();
         }
         else
         {
            this.openPanel();
         }
      }
      
      public function showReward() : void
      {
         var _loc1_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc4_:String = "你选择投票的武魂可能会在6月12日回归战魂殿哦！";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"提示",3);
         _loc1_ = 0;
         while(_loc1_ < REWARD_LIST.length)
         {
            _loc5_ = REWARD_LIST[_loc1_];
            _loc3_ = GameData.g_propList.getProp(_loc5_[0]);
            _loc3_.curHeapNum = _loc5_[1];
            _loc2_.pustProp(_loc3_);
            _loc2_.yesLabel = "领取";
            _loc2_.yesCallBack = requestReward;
            _loc2_.noCallBack = showButton;
            _loc1_++;
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function requestReward() : void
      {
         Send.requestSpringBackReward();
      }
      
      public function receiveSpringInfo(param1:int) : void
      {
         m_status = param1;
         this.updateStatus();
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function updateStatus() : void
      {
         switch(m_status)
         {
            case 0:
               break;
            case 1:
               showReward();
         }
      }
   }
}

