package func.signIn
{
   import cfg.constCFG;
   import control.prompt.message.AbsPromptMessage;
   import func.nation.UnitedNationsModule;
   
   public class PromptMsgGetTorch extends AbsPromptMessage
   {
      
      public function PromptMsgGetTorch()
      {
         super();
         m_type = 3;
      }
      
      override public function get title() : String
      {
         return "第三届神将武运会";
      }
      
      override public function get content() : String
      {
         var _loc1_:int = int(UnitedNationsModule.getInstance().priData[1]);
         return "恭喜你收到武运会神圣的火炬！<br><font color=\'#ff0000\'>" + constCFG.NationName[_loc1_] + "</font>对你在武运会的表现非常期待，加油啊！";
      }
      
      override public function onOk(param1:Object = null) : void
      {
      }
      
      override public function get okLabel() : String
      {
         return "领取并装扮";
      }
   }
}

