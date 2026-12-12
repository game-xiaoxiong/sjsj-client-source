package func.clientClue
{
   public class FindSisterConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_panel:int;
      
      private var m_specialId:int;
      
      private var m_tip:String;
      
      private var m_errorTip:String;
      
      private var m_specialNum:int;
      
      private var m_otherNum:int;
      
      public function FindSisterConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Id"];
         m_panel = param1["Panel"];
         m_specialId = param1["SpecialId"];
         m_tip = param1["Tip"];
         m_errorTip = param1["ErrorTip"];
         m_specialNum = param1["SpecialNum"];
         m_otherNum = param1["OtherNum"];
      }
      
      public function get otherNum() : int
      {
         return m_otherNum;
      }
      
      public function get specialNum() : int
      {
         return m_specialNum;
      }
      
      public function get errorTip() : String
      {
         return m_errorTip;
      }
      
      public function get tip() : String
      {
         return m_tip;
      }
      
      public function get specialId() : int
      {
         return m_specialId;
      }
      
      public function get panel() : int
      {
         return m_panel;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

