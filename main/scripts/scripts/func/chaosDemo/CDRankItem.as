package func.chaosDemo
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class CDRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtMyRank:TextField;
      
      private var m_txtMyName:TextField;
      
      private var m_txtMyDmg:TextField;
      
      private var m_data:Array;
      
      public function CDRankItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         init();
      }
      
      private function init() : void
      {
         m_txtMyRank = m_content["fla_txtId"];
         m_txtMyRank.text = "";
         m_txtMyName = m_content["fla_txtName"];
         m_txtMyName.text = "";
         m_txtMyDmg = m_content["fla_txtDmg"];
         m_txtMyDmg.text = "";
      }
      
      public function setData(param1:Array) : void
      {
         m_data = param1;
         if(m_data)
         {
            m_txtMyRank.text = param1[0];
            m_txtMyName.text = param1[1];
            m_txtMyDmg.text = ChaosDemoControl.getInstance().formatWanStr(param1[2]);
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

