package func.traveler
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.traveler.TravelerSend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class TravelerSeletePanel extends F_window
   {
      
      private var m_vecItems:Vector.<TravelerItem>;
      
      private var m_btnSure:F_button;
      
      public function TravelerSeletePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["TravelerUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Traveler_Main") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
         updateSoul();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
         addInit();
         updateSoul();
      }
      
      private function updateSoul() : void
      {
         for each(var _loc1_:TravelerItem in m_vecItems)
         {
            _loc1_.updateSoul();
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeInit();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<TravelerItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecItems.push(new TravelerItem(m_mainView["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnSure = new F_button(m_mainView["fla_btnSure"]);
         addInit();
      }
      
      private function addInit() : void
      {
         m_btnSure.addEventListener("click",onSeleteBranch);
         for each(var _loc1_:TravelerItem in m_vecItems)
         {
            _loc1_.addInit();
         }
      }
      
      private function removeInit() : void
      {
         m_btnSure.removeEventListener("click",onSeleteBranch);
         for each(var _loc1_:TravelerItem in m_vecItems)
         {
            _loc1_.removeInit();
         }
      }
      
      public function updateData() : void
      {
         if(m_vecItems == null)
         {
            return;
         }
         for each(var _loc1_:TravelerItem in m_vecItems)
         {
            _loc1_.updateData();
         }
      }
      
      private function onSeleteBranch(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(TravelerControll.instance.iIndex);
         if(_loc2_)
         {
            if(_loc2_.ball.iTraveler > 1)
            {
               _loc3_ = "进行行者解放，该武魂洗炼过行者的属性将重置，确认进行行者解放吗？";
               _loc4_ = new PromptMsgCanCallBack(_loc3_,"提示",4);
               _loc4_.yesLabel = "确定";
               _loc4_.yesCallBack = sendChoose;
               _loc4_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc4_);
            }
            else
            {
               sendChoose();
            }
         }
      }
      
      private function sendChoose() : void
      {
         TravelerSend.requestWalkerChooseBranch(TravelerControll.instance.iType,TravelerControll.instance.iIndex,TravelerControll.instance.iSeletedItemIndex + 1,TravelerControll.instance.iComsume);
         this.hide();
      }
   }
}

