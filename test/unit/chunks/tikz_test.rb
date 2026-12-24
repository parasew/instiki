#!/usr/bin/env ruby

require File.expand_path(File.dirname(__FILE__) + '/../../test_helper')
require 'chunks/tikz'
require 'nokogiri'

class TikzTest < Test::Unit::TestCase
  include ChunkMatch

if ENV['tikz_server']

  def test_simple_tikzpicture
  match_pattern(Tikz, '\begin{tikzpicture}a\end{tikzpicture}',
    :plain_text => 'a',
    :unmask_text => Regexp.new("<svg xmlns=\"http:\/\/www.w3.org\/2000\/svg\" xmlns:xlink=\"http:\/\/www.w3.org\/1999\/xlink\"" +
    " width=\"388.543\" height=\"0\" viewBox=\"0 0 388.543 0\">\n</svg>")
  )
  end

  def test_equation_nowiki
  match_pattern(Tikz, '\begin{tikzpicture}\node[anchor=east] at (-1,-0.5) {$a$};\end{tikzpicture}',
    :plain_text => Regexp.new('\\\node\[anchor=east\] at \(-1,-0\.5\) \{\$a\$\};'),
    :unmask_text => Regexp.new("<svg xmlns=\"http:\/\/www.w3.org\/2000\/svg\" xmlns:xlink=\"http:" +
    "\/\/www.w3.org\/1999\/xlink\" width=\"14.824\" height=\"13.759\" viewBox=\"0 0 14.824 13.759" +
    "\">\n<defs>\n<g>\n<g id=\"glyph[0-9]+--0-0\">\n<path d=\"M 5.90625 -5.546875 L 5.28125 -5.54" +
    "6875 L 4.859375 -5 L 4.8125 -5 C 4.609375 -5.296875 4.234375 -5.625 3.625 -5.625 C 1.953125 " +
    "-5.625 0.59375 -3.859375 0.59375 -1.609375 C 0.578125 -0.421875 1.1875 0.140625 1.96875 0.14" +
    "0625 C 2.640625 0.140625 3.375 -0.25 3.984375 -1 L 4.0625 -1 C 4.03125 -0.78125 3.984375 -0." +
    "640625 3.984375 -0.40625 C 3.984375 -0.078125 4.234375 0.125 4.625 0.125 C 5.375 0.125 5.843" +
    "75 -0.40625 6.328125 -1.140625 L 6.09375 -1.3125 C 5.953125 -1.109375 5.609375 -0.703125 5.2" +
    "34375 -0.703125 C 5.046875 -0.703125 5 -0.796875 5 -0.953125 C 5 -1.125 5.046875 -1.390625 5" +
    ".046875 -1.390625 Z M 4.578125 -4.078125 C 4.578125 -3.671875 4.359375 -2.578125 4.234375 -2" +
    ".109375 C 4.015625 -1.265625 3.25 -0.640625 2.515625 -0.640625 C 1.96875 -0.640625 1.625 -0." +
    "9375 1.625 -1.96875 C 1.625 -3.578125 2.375 -5.1875 3.546875 -5.1875 C 4.203125 -5.1875 4.57" +
    "8125 -4.640625 4.578125 -4.078125 Z M 4.578125 -4.078125 \"\/>\n<\/g>\n<\/g>\n<\/defs>\n<g f" +
    "ill=\"rgb.0%, 0%, 0%.\" fill-opacity=\"1\">\n<use xlink:href=\"#glyph[0-9]+--0-0\" x=\"3.9" +
    "18197\" y=\"9.528107\"\/>\n<\/g>\n<\/svg>"
    )
  )
  end
end
end
