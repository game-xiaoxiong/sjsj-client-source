package ui.login.base
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   import wx.core.ILabel;
   import wx.core.ISelectable;
   
   public class UserNameRenderer extends ItemRenderer implements ISelectable, ILabel
   {
      
      protected var m_renderer:MovieClip;
      
      protected var m_resName:String;
      
      private var m_name:F_label;
      
      private var m_close:F_button;
      
      private var m_selectedEff:MovieClip;
      
      private var m_selected:Boolean;
      
      public function UserNameRenderer()
      {
         super();
         m_resName = "SJ_Login_UserNameRenderer";
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new UserNameRenderer();
      }
      
      protected function initUI() : void
      {
         m_renderer = Global.g_ResourcesManager.getResForDisObj(m_resName) as MovieClip;
         m_name = new F_label(m_renderer["fla_textName"]);
         m_selectedEff = m_renderer["fla_mcSelectEff"];
         m_selectedEff.visible = false;
         mouseChildren = true;
         mouseEnabled = true;
         if(m_renderer["fla_btnClose"])
         {
            m_close = new F_button(m_renderer["fla_btnClose"]);
            m_close.addEventListener("click",onCloseBtnClick);
         }
         addEventListener("mouseOver",onMouseOverHandler);
         addEventListener("mouseOut",onMouseOutHandler);
         addElement(m_renderer);
         invalidateSize();
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_selectedEff)
         {
            return;
         }
         measuredHeight = m_selectedEff.height;
         measuredWidth = m_selectedEff.width;
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         if(parent)
         {
            parent.dispatchEvent(new LocalEvent("clear",m_name.text));
         }
      }
      
      private function onMouseOverHandler(param1:MouseEvent) : void
      {
         m_selectedEff.visible = true;
      }
      
      private function onMouseOutHandler(param1:MouseEvent) : void
      {
         m_selectedEff.visible = false;
      }
      
      override public function get data() : Object
      {
         return m_name.text;
      }
      
      override public function set data(param1:Object) : void
      {
         m_name.text = String(param1);
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      public function get labelField() : String
      {
         return m_name.text;
      }
      
      public function set labelField(param1:String) : void
      {
      }
      
      public function get labelFunction() : Function
      {
         return null;
      }
      
      public function set labelFunction(param1:Function) : void
      {
      }
      
      public function get label() : String
      {
         return m_name.text;
      }
   }
}

