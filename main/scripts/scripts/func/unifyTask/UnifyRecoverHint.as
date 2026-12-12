package func.unifyTask
{
   import control.prompt.message.AbsPromptMessage;
   
   public class UnifyRecoverHint extends AbsPromptMessage
   {
      
      private var m_textType:int;
      
      public function UnifyRecoverHint(param1:int)
      {
         super();
         m_textType = param1;
         m_type = 4;
         initHint();
      }
      
      private function initHint() : void
      {
         switch(m_textType)
         {
            case 0:
               m_msg = "战鬼张苞占领了你的主城，快打败他们夺回主城吧。";
               break;
            case 1:
               m_msg = "(╰_╯)#妖道于吉、战鬼曹丕正在你的兵营内大肆破坏！";
               break;
            case 2:
               m_msg = "≧△≦注意！战鬼颜良、文丑占领了你的仓库。";
               break;
            case 3:
               m_msg = "⊙０⊙小伙伴们惊呆了！！！你的产粮坊已被食人魔孟获以及其夫人祝融占领。";
               break;
            case 4:
               m_msg = "两大美女甄宓、吕玲绮带着一大波战鬼正朝你的采石场靠近！";
               break;
            case 5:
               m_msg = "如果不能战胜战鬼将军夏侯惇与黑暗系美少女关凤，你的防御塔将被彻底摧毁。";
         }
      }
      
      override public function get title() : String
      {
         return "系统提示";
      }
      
      override public function get okLabel() : String
      {
         return "马上就去";
      }
      
      override public function get cancelLabel() : String
      {
         return "稍后再去";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         UnifyTaskModule.getInstance().enterPass();
      }
      
      override public function onCancel() : void
      {
         UnifyTaskModule.getInstance().cancelPass();
      }
   }
}

