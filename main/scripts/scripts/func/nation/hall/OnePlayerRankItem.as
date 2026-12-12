package func.nation.hall
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.nation.UnitedNationsModule;
   import uiComponent.text.F_label;
   import utils.TextFieldUtil;
   
   public class OnePlayerRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_textRank:F_label;
      
      private var m_textContributeCount:F_label;
      
      private var m_textPlayerName:F_label;
      
      public function OnePlayerRankItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textRank = new F_label(m_content["fla_textRank"] as TextField);
         m_textRank.text = this.m_index.toString();
         m_textContributeCount = new F_label(m_content["fla_textContributeCount"] as TextField);
         m_textPlayerName = new F_label(m_content["fla_textPlayerName"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc1_:OneNormalRankInfo = UnitedNationsModule.getInstance().getNormalRankInfoByIndex(this.m_index);
         if(_loc1_)
         {
            this.m_textRank.text = _loc1_.rank.toString();
            this.m_textContributeCount.text = _loc1_.contribute.toString();
            if(_loc1_.vipStatus == 1 || _loc1_.vipStatus == 3)
            {
               m_textPlayerName.htmlText = TextFieldUtil.getHtmlFont(_loc1_.name);
               m_textPlayerName.textField.filters = TextFieldUtil.VipBorder;
            }
            else
            {
               m_textPlayerName.htmlText = TextFieldUtil.getHtmlFont(_loc1_.name,"FFFFFF");
               m_textPlayerName.textField.filters = TextFieldUtil.FontBorder;
            }
         }
         else
         {
            this.m_textContributeCount.text = "";
            m_textPlayerName.htmlText = TextFieldUtil.getHtmlFont("虚位以待","FFFFFF");
            m_textPlayerName.textField.filters = TextFieldUtil.FontBorder;
         }
      }
   }
}

