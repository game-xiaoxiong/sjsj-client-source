package func.sportGameThird.ui
{
   import flash.display.MovieClip;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameActivityConfigDataItem;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class SportGameItemScore
   {
      
      private var m_content:MovieClip;
      
      private var m_uiIndex:int;
      
      private var m_txtName:F_label;
      
      private var m_txtFirstStep:F_label;
      
      private var m_txtFinalStep:F_label;
      
      private var m_dataItem:SportGameActivityConfigDataItem;
      
      private var m_data:Object;
      
      public function SportGameItemScore(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_uiIndex = param2 + 2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtFinalStep = new F_label(m_content["fla_txtFinalStep"]);
         m_txtFirstStep = new F_label(m_content["fla_txtFirstStep"]);
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtFinalStep.bold = true;
         m_txtFirstStep.bold = true;
         m_txtName.bold = true;
      }
      
      public function update() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         m_data = SportGameActivityConfigData.getInstance().getSportsDataById(m_uiIndex);
         if(m_data != null)
         {
            m_txtName.text = m_data["ActivityName"];
            m_txtName.visible = false;
            _loc1_ = StringUtil.replace(m_data["FirstStepInfo"],"\\n","\n");
            m_txtFirstStep.text = _loc1_;
            _loc2_ = StringUtil.replace(m_data["FinalStepInfo"],"\\n","\n");
            m_txtFinalStep.text = _loc2_;
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

