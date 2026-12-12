package newFunc.soulStory
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class OneSoulPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_txtSoulName:F_label;
      
      private var m_txtCamp:F_label;
      
      private var m_txtRelation:F_label;
      
      private var m_txtHobby:F_label;
      
      private var m_txtContent:F_label;
      
      public function OneSoulPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_txtSoulName = new F_label(m_content["fla_txtSoulName"]);
         m_txtCamp = new F_label(m_content["fla_txtCamp"]);
         m_txtRelation = new F_label(m_content["fla_txtRelation"]);
         m_txtHobby = new F_label(m_content["fla_txtHobby"]);
         m_txtContent = new F_label(m_content["fla_txtContent"]);
      }
      
      public function update(param1:SoulStoryData) : void
      {
         if(!param1)
         {
            return;
         }
         m_txtSoulName.text = param1.soulName;
         m_txtCamp.text = param1.camp;
         var _loc2_:String = StringUtil.replace(param1.relation,"\\n","\n");
         m_txtRelation.text = _loc2_;
         m_txtHobby.text = param1.hobby;
         var _loc3_:String = StringUtil.replace(param1.story,"\\n","\n");
         m_txtContent.text = _loc3_;
      }
   }
}

