package func.areavote
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import net.protocol.areavote.AreaVoteSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class VoteAreaItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_btnVote:F_button;
      
      private var m_txtVoteNum:F_label;
      
      private var m_txtVoteBuff:F_label;
      
      private var m_vecBtns:Vector.<F_button>;
      
      private var m_xml:Object;
      
      public function VoteAreaItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcView = param1;
         m_iIndex = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         m_btnVote = new F_button(m_mcView["fla_btnVote"]);
         m_btnVote.addEventListener("click",onClcik);
         m_txtVoteNum = new F_label(m_mcView["fla_txtVoteNum"]);
         m_txtVoteNum.text = "";
         m_txtVoteBuff = new F_label(m_mcView["fla_txtVoteBuff"]);
         m_txtVoteBuff.text = "";
         m_mcView["fla_txtVote"].htmlText = "<a href=\'event:aa\'>我要支持</a>";
         m_mcView["fla_txtVote"].addEventListener("link",onLink);
         m_vecBtns = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(m_mcView.hasOwnProperty("fla_btnEnterRoom" + _loc1_))
            {
               m_vecBtns.push(new F_button(m_mcView["fla_btnEnterRoom" + _loc1_]));
               m_vecBtns[_loc1_].addEventListener("click",onEnterRoom);
            }
            _loc1_++;
         }
         m_txtVoteNum.visible = false;
         m_mcView["fla_txtVote"].visible = false;
         m_btnVote.visible = false;
         updateData();
      }
      
      public function updateData() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         m_txtVoteNum.text = AreaVoteData.instance.getiVoteAreaNumByIndex(m_iIndex - 1).toString();
         if(AreaVoteData.instance.iVoteNum >= 1)
         {
            m_btnVote.appGrey(true);
         }
         else
         {
            m_btnVote.appGrey(false);
         }
         m_xml = AreaVoteControll.instance.getArenaDateBySoulNation(m_iIndex);
         switch(m_iIndex - 1)
         {
            case 0:
               _loc1_ = "魏国";
               _loc2_ = "暴击:+400";
               break;
            case 1:
               _loc1_ = "蜀国";
               _loc2_ = "攻击:+100";
               break;
            case 2:
               _loc1_ = "吴国";
               _loc2_ = "防御:+300";
               break;
            case 3:
               _loc1_ = "群雄";
               _loc2_ = "内力:+50";
         }
         m_txtVoteBuff.text = "出战" + _loc1_ + "武魂" + _loc2_;
         m_mcView.filters = F_button.FILTER_GREY_COLOR;
      }
      
      private function onClcik(param1:MouseEvent) : void
      {
         if(AreaVoteData.instance.iVoteNum >= 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("今天已经投过票了，明天再来吧");
            return;
         }
         AreaVoteSend.sendVote(m_iIndex);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         onClcik(null);
      }
      
      private function onEnterRoom(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyTextAtMousePosition("擂台赛已经关闭");
      }
   }
}

