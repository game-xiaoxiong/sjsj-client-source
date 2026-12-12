package func.sportGameThird.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.sportGameThird.data.SportGameScoreData;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class SportGameScoreRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_achData:SportGameScoreData;
      
      private var m_selected:Boolean;
      
      private var m_name:F_label;
      
      private var m_score:F_label;
      
      private var m_scoreLimit:F_label;
      
      private var m_finalScore:F_label;
      
      private var m_finalScoreLimit:F_label;
      
      private var m_arr:Array;
      
      public function SportGameScoreRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new SportGameScoreRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SportGameThird_Socre_Item") as MovieClip;
         m_name = new F_label(m_achRender["fla_txtName"]);
         m_score = new F_label(m_achRender["fla_txtStart"]);
         m_scoreLimit = new F_label(m_achRender["fla_txtStartLimit"]);
         m_finalScore = new F_label(m_achRender["fla_txtEnd"]);
         m_finalScoreLimit = new F_label(m_achRender["fla_txtEndLimit"]);
         m_name.bold = true;
         m_score.bold = true;
         m_scoreLimit.bold = true;
         m_finalScore.bold = true;
         m_finalScoreLimit.bold = true;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      public function updateAchInfo(param1:SportGameScoreData) : void
      {
         m_name.text = param1.desc;
         m_score.text = param1.score;
         m_scoreLimit.text = param1.maxScore;
         m_finalScore.text = param1.finalScore;
         m_finalScoreLimit.text = param1.finalMaxScore;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as SportGameScoreData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 4;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

