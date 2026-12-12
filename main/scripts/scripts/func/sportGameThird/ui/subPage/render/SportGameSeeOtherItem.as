package func.sportGameThird.ui.subPage.render
{
   import flash.display.MovieClip;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameScoreData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class SportGameSeeOtherItem extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_itemList:Vector.<SportGameScoreData>;
      
      public function SportGameSeeOtherItem(param1:MovieClip, param2:*)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_itemList = new Vector.<SportGameScoreData>();
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtName.bold = true;
         m_txtScore = new F_label(m_content["fla_txtLimit"]);
         m_txtScore.bold = true;
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(!m_content)
         {
            return;
         }
         if(param1)
         {
            m_itemList = SportGameActivityConfigData.getInstance().m_scoreItemList;
            _loc2_ = 0;
            while(_loc2_ < m_itemList.length)
            {
               if(m_itemList[_loc2_].Id == param1[0])
               {
                  m_txtName.text = m_itemList[_loc2_].desc;
                  if(param1[1] >= m_itemList[_loc2_].finalMaxScore)
                  {
                     m_txtScore.htmlText = "<font color=\'#00FF00\'>" + param1[1] + "/" + m_itemList[_loc2_].finalMaxScore + "</font>";
                  }
                  else
                  {
                     m_txtScore.htmlText = "<font color=\'#FF0000\'>" + param1[1] + "/" + m_itemList[_loc2_].finalMaxScore + "</font>";
                  }
               }
               _loc2_++;
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

