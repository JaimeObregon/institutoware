#include <conio.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

typedef unsigned char   BYTE;
typedef unsigned int    WORD;
typedef unsigned int    DWORD;

struct pgm_head
{
  char type[3];
  WORD x_res,
       y_res,
       grayscale;
};

struct pgm_line
{
  BYTE   *buffer;
  WORD   num_line;
  struct pgm_line *prev,
                  *next;
};

/* Functions */
void *getmem(size_t size);

/***************************************************************************/
int main(int argc, char *argv[])
{
  FILE *stream, *text;
  WORD i, j, k,
       wide_factor, wide,
       error, min_error;
  int  x, y;
  time_t init_time;
  DWORD  elapsed_time;
  struct pgm_head head;
  struct pgm_line *first, *current,
                  *probe, *minimum,
                  *first_sort;


  directvideo = 1;                   /* Fast video output */
  cputs("ANTINAG.EXE/386 v3.0 - February 1995 - By Toni Cebri n -\r\n");
  cputs("Decodes NAGRAVISION images.\r\n\r\n");
  if (argc != 5)
  {
    cputs(" Use: ANTINAG src.pgm dest.pgm report.log WIDE_factor\r\n\r\n");
    cputs(" Notes: PGM type must be P5.\r\n");
    cputs("        WIDE_factor in ]0,100], (100 best quality).\r\n\r\n");
    cputs(" Example: ANTINAG nagra1.pgm nagra1-d.pgm nagra1.log 25\r\n");
    return(-1);
  }


  cputs(" - Checking WIDE_factor... ");
  wide_factor = atoi(argv[4]);
  if (wide_factor <= 0 || wide_factor > 100)
  {
    cputs("NO (Out of range).\r\n");
    return(-1);
  }
  cprintf("OK (%u%%)\r\n", wide_factor);


  cprintf(" - Opening input file (%s)... ", argv[1]);
  if ( (stream = fopen(argv[1], "rb")) == NULL )
  {
    cputs("NO (Cannot open file).\r\n");
    return(-1);
  }
  cputs("OK\r\n");


  cputs(" - Checking PGM header... ");
  fscanf(stream, "%2s\n%u %u\n%u\n", head.type, &head.x_res, &head.y_res, &head.grayscale);
  if (strcmp("P5",head.type) || !head.x_res || !head.y_res || !head.grayscale)
  {
    cputs("NO (Incorrect PGM header).\r\n");
    return(-1);
  }
  cputs("OK\r\n");


  cputs(" - Allocating memory... ");
  first = (struct pgm_line *)getmem(sizeof(struct pgm_line));
  first->prev = NULL;
  current = first;
  for (i = 1; i < head.y_res; i++)
  {
    current->next = (struct pgm_line *)getmem(sizeof(struct pgm_line));
    (current->next)->prev = current;
    current = current->next;
  }
  current->next = NULL;
  cputs("OK\r\n");


  cputs(" - Reading PGM image lines... ");
  i = 0;
  current = first;
  while (current != NULL)
  {
    current->buffer = (BYTE *)getmem(head.x_res);
    fread(current->buffer, 1, head.x_res, stream);
    current->num_line = ++i;
    current = current->next;
  }
  cputs("OK\r\n");
  fclose(stream);


  cputs(" - Resorting image lines... ");
  init_time = time(NULL);
  x = wherex();
  y = wherey();
  i = 0;
  wide = (WORD)(head.y_res * (wide_factor/100.0));
  current = first_sort = first;
  first = first->next;
  if (first != NULL)
    first->prev = NULL;
  while (first != NULL)
  {
    gotoxy(x, y);
    cprintf("%4u", head.y_res - ++i);
    min_error = 0xFFFF;
    k = 0;
    probe = first;
    while (probe != NULL && k <= wide)    /* Search the minimum error line */
    {
      for (j = 0, error = 0; j < head.x_res; j++)
        error += abs(current->buffer[j] - probe->buffer[j]);
      if (error < min_error)
      {
        min_error = error;
        minimum = probe;
      }
      k++;
      probe = probe->next;
    }
    /* Move minimum from normal list to sorted list */
    if (minimum->next != NULL)       /* Is the last line from normal list? */
      (minimum->next)->prev = minimum->prev;
    if (minimum->prev != NULL)       /* Is the first line from normal list? */
      (minimum->prev)->next = minimum->next;
    else                             /* Yes, set new first line */
      first = minimum->next;
    /* minimum->prev = current;         Don't need backwards references in
                                       sorted list */
    current->next = minimum;
    current = minimum;
  }
  gotoxy(x, y);
  elapsed_time = (DWORD)difftime(time(NULL), init_time);
  cprintf("OK (%u min, %u sec)\r\n", elapsed_time / 60, elapsed_time % 60);


  cprintf(" - Writting output files (%s, %s)... ", argv[2], argv[3]);
  stream = fopen(argv[2], "wb");
  text = fopen(argv[3], "wt");
  fprintf(stream, "%2s\012%u %u\012%u\012", head.type, head.x_res, head.y_res, head.grayscale);
  current = first_sort;
  while (current != NULL)
  {
    fwrite(current->buffer, 1, head.x_res, stream);
    fprintf(text, "%u\n", current->num_line);
    current = current->next;
  }
  fclose(stream);
  fclose(text);
  cputs("OK\r\n");

  return(0);
}
/***************************************************************************/
void *getmem(size_t size)
{
  void *ptr;


  if ( (ptr = (void *)malloc(size)) == NULL)
  {
    cputs("NO (Not enough memory).\r\n");
    exit(1);
  }
  return(ptr);
}
/***************************************************************************/