package func.orbmentTask
{
   import control.prompt.message.AbsPromptMessage;
   
   public class PromptOrbmentTaskEnterPass extends AbsPromptMessage
   {
      
      private var m_country:int;
      
      private var m_index:int;
      
      public function PromptOrbmentTaskEnterPass(param1:int, param2:int)
      {
         super();
         this.m_country = param1;
         this.m_index = param2;
         this.title = param1 <= 4 ? "星魂挑战" : "派送请帖";
         var _loc3_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(param1);
         this.content = _loc3_.getDescribeByIndex(this.m_index);
      }
      
      override public function get type() : int
      {
         return 2;
      }
      
      override public function get yesLabel() : String
      {
         return "挑战";
      }
      
      override public function get noLabel() : String
      {
         return "放弃";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         OrbmentTaskModule.getInstance().confirmEnterPass(this.m_country,this.m_index);
      }
   }
}

