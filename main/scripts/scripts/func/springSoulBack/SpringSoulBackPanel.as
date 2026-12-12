package func.springSoulBack
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.vip.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class SpringSoulBackPanel extends F_window
   {
      
      private const ITEM_NUM:int = 10;
      
      private const SOUL_LIST:Array = [10302,10400,10089,10101,10079,10104,10154,10059,10017,10016];
      
      private var m_btnConfirm:F_button;
      
      private var m_checkBoxList:F_checkBoxGroup;
      
      private var m_voteVec:Vector.<F_label>;
      
      public function SpringSoulBackPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SpringSoulBackQuestion"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SpringSoulBackQuestion_Mc") as MovieClip;
         m_mainView.x = 20;
         m_checkBoxList = new F_checkBoxGroup();
         m_voteVec = new Vector.<F_label>();
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_checkBoxList.pushCheckBoxMc(m_mainView["fla_checkBox" + _loc1_] as MovieClip);
            m_checkBoxList.unSelectItem(_loc1_);
            m_voteVec.push(new F_label(m_mainView["fla_txtVote" + (_loc1_ - 1)]));
            _loc1_++;
         }
         m_checkBoxList.selectLimit = 4;
         m_btnConfirm = new F_button(m_mainView["fla_btnSubmit"] as SimpleButton);
         m_btnConfirm.enabled = false;
         m_btnConfirm.addEventListener("click",onSubmit);
         super.createChildren();
         this.refresh();
      }
      
      private function onSubmit(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = m_checkBoxList.getSelectedArr();
         if(_loc4_.length < 4)
         {
            PromptControl.getInstance().autoDestroyText("请选够4个武魂");
            return;
         }
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_.push({
               "type":1,
               "answer":SOUL_LIST[_loc4_[_loc3_] - 1]
            });
            _loc3_++;
         }
         Send.sendResearch(4,_loc2_);
      }
      
      private function onChangeSelectState(param1:MouseEvent) : void
      {
         if(m_checkBoxList.getSelectedArr().length == 4 && SpringSoulBackModule.getInstance().myVoteList.length == 0)
         {
            m_btnConfirm.enabled = true;
         }
         else
         {
            m_btnConfirm.enabled = false;
         }
         if(SpringSoulBackModule.getInstance().myVoteList.length == 0)
         {
            m_checkBoxList.addEventListener("click",onChangeSelectState);
            m_checkBoxList.enableSelect(true);
         }
         else
         {
            m_checkBoxList.removeEventListener("click",onChangeSelectState);
            m_checkBoxList.enableSelect(false);
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               if(SpringSoulBackModule.getInstance().checkSoulVoted(SOUL_LIST[_loc1_]))
               {
                  m_checkBoxList.selectItem(_loc1_ + 1);
               }
               else
               {
                  m_checkBoxList.unSelectItem(_loc1_ + 1);
               }
               if(SpringSoulBackModule.getInstance().voteList[SOUL_LIST[_loc1_]])
               {
                  this.m_voteVec[_loc1_].text = SpringSoulBackModule.getInstance().voteList[SOUL_LIST[_loc1_]].toString();
               }
               else
               {
                  this.m_voteVec[_loc1_].text = "0";
               }
               _loc1_++;
            }
            this.onChangeSelectState(null);
         }
      }
      
      override public function windowClose() : void
      {
         this.hide();
      }
   }
}

