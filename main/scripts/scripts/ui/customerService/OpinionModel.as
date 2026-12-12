package ui.customerService
{
   import cfg.Global;
   import data.DataChatMsg;
   import data.customerService.CommonProblem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class OpinionModel extends ItemRenderer implements ISelectable
   {
      
      private var m_view:MovieClip;
      
      private var m_opinionBtn:F_button;
      
      private var m_opinionTxt:TextField;
      
      private var m_selected:Boolean;
      
      private var m_answer:String;
      
      public function OpinionModel()
      {
         super();
         buttonMode = true;
         mouseChildren = true;
      }
      
      override public function newInstance() : *
      {
         return new OpinionModel();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_view = Global.g_ResourcesManager.getResForDisObj("SJ_CustomService_Opinion") as MovieClip;
         m_opinionTxt = m_view["fla_mcTitle"];
         m_opinionTxt.mouseEnabled = false;
         m_opinionTxt.selectable = false;
         m_opinionBtn = new F_button(m_view["fla_btnOpinion"]);
         m_opinionBtn.addEventListener("click",onClickHandler);
         addElement(m_view);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:DataChatMsg = new DataChatMsg();
         _loc2_.playerName = "<font color=\'#ff22cc\' size=\'12px\'>纯猫猫</font>";
         _loc2_.msgStr = m_answer;
         CustomerServiceControl.getInstance().addContent(_loc2_);
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:CommonProblem = param1 as CommonProblem;
         if(!_loc2_)
         {
            return;
         }
         m_opinionTxt.text = _loc2_.title;
         m_answer = _loc2_.answer;
         m_answer = m_answer.replace("充值","<font color=\'#0FF000\'><a color=\'#aa2288\' href=\'event:myEvent1\'>充值</a></font>");
         m_answer = m_answer.replace("技能","<font color=\'#0FF000\'><a color=\'#aa2288\' href=\'event:myEvent2\'>技能</a></font>");
         m_answer = m_answer.replace("武魂升级","<font color=\'#0FF000\'><a color=\'#aa2288\' href=\'event:myEvent3\'>武魂升级</a></font>");
         m_answer = m_answer.replace("GP","<font color=\'#0FF000\'><a color=\'#aa2288\' href=\'event:myEvent4\'>GP</a></font>");
         m_answer = m_answer.replace("猎魂殿","<font color=\'#0FF000\'><a color=\'#aa2288\' href=\'event:myEvent5\'>猎魂殿</a></font>");
      }
      
      override protected function measure() : void
      {
         measuredWidth = 240;
         measuredHeight = 28;
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
         m_opinionBtn.selected = m_selected;
      }
   }
}

