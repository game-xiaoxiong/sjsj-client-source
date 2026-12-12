package ui.login.base
{
   import flash.display.MovieClip;
   import uiComponent.button.F_mcButton;
   import uiComponent.text.F_label;
   
   public class SelectServerBtn extends F_mcButton
   {
      
      private var m_skin:MovieClip;
      
      private var m_frame:MovieClip;
      
      private var m_popularityBar:MovieClip;
      
      private var m_normalIcon:MovieClip;
      
      private var m_friendIcon:MovieClip;
      
      private var m_fullIcon:MovieClip;
      
      private var m_serverName:F_label;
      
      private var m_serverIndex:F_label;
      
      private var m_nameLab:String;
      
      private var m_popularity:int;
      
      private var m_frameType:int;
      
      private var m_index:int;
      
      public function SelectServerBtn(param1:MovieClip)
      {
         super(param1);
         initUI();
      }
      
      private function initUI() : void
      {
         m_skin = m_button["fla_mcServerBtnSkin"];
         m_frame = m_skin["fla_mcFrame"];
         m_normalIcon = m_skin["fla_mcFightIcon"];
         m_friendIcon = m_skin["fla_mcFriendIcon"];
         m_fullIcon = m_skin["fla_mcFullIcon"];
         m_popularityBar = m_skin["fla_mcNumberBar"];
         m_serverName = new F_label(m_skin["fla_textServerName"]);
         m_serverIndex = new F_label(m_skin["fla_textServerIndex"]);
         m_friendIcon.visible = false;
         m_fullIcon.visible = false;
         m_popularityBar.gotoAndStop(1);
         m_frame.gotoAndStop(1);
         effShowState = m_overState;
      }
      
      public function get frameType() : int
      {
         return m_frameType;
      }
      
      public function set frameType(param1:int) : void
      {
         m_frameType = param1;
         if(param1 >= 1 && param1 <= 3)
         {
            m_frame.gotoAndStop(param1);
         }
      }
      
      public function get labelText() : String
      {
         return m_nameLab;
      }
      
      public function set labelText(param1:String) : void
      {
         m_nameLab = param1;
         m_serverName.text = m_nameLab;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function set index(param1:int) : void
      {
         m_index = param1;
         m_serverIndex.text = m_index.toString();
      }
      
      public function get popularity() : int
      {
         return m_popularity;
      }
      
      public function set popularity(param1:int) : void
      {
         m_popularity = param1;
         if(m_popularity >= 1 && m_popularity <= 5)
         {
            m_popularityBar.gotoAndStop(m_popularity);
            m_fullIcon.visible = false;
         }
         else
         {
            m_popularityBar.gotoAndStop(5);
            m_fullIcon.visible = true;
         }
      }
   }
}

