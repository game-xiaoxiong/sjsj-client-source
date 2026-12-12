package debuge.newstoryediter
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textInput;
   
   public class NewStoryVar extends Sprite
   {
      
      private var m_mcView:MovieClip;
      
      private var m_strShow:String;
      
      private var m_strKey:String;
      
      private var m_showTx:F_label;
      
      private var m_txtVar:F_textInput;
      
      public function NewStoryVar()
      {
         super();
         m_mcView = Global.g_ResourcesManager.getResForDisObj("SJ_NewEditer_StoryItem") as MovieClip;
         this.addChild(m_mcView);
         m_showTx = new F_label(m_mcView["fla_txtShow"]);
         m_txtVar = new F_textInput(m_mcView["fla_txtStoryId"]);
      }
      
      public function initVar(param1:String, param2:String) : void
      {
         m_strShow = param1;
         m_strKey = param2;
         m_showTx.text = m_strShow;
      }
      
      public function updateVar(param1:String) : void
      {
         m_txtVar.text = param1;
      }
      
      public function get strKey() : String
      {
         return m_strKey;
      }
      
      public function getValue() : String
      {
         return String(m_txtVar.text);
      }
   }
}

